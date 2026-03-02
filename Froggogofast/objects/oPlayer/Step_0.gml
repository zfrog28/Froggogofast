if place_meeting(x, y+2, ground){
	if keyboard_check(vk_space){
		alarm_set(1, 30);
		y_speed= momentum*-1-6;
		sprite_index = sFrogjumping;
		image_speed = 2+momentum;
	}else{
	y_speed= 2;
}
}
if (alarm_get(1) < 1){
	y_speed=2;
}
if (keyboard_check(vk_right)){
	sprite_index = sFrogwalker;
	image_xscale = 2;
	x_speed= momentum*1+2;
} else if (keyboard_check(vk_left)){
	sprite_index = sFrogwalker;
	image_xscale = -2;
	x_speed= momentum*-1-2;
} else {
	x_speed = 0
}
move_and_collide(x_speed, y_speed, ground);

if (y > room_height or y < 0 or x > room_width or x < 0){ // if the player is outside of the room

    room_restart(); 
}
if (x_speed+y_speed = 0){
	sprite_index = sFrogstanding;
}