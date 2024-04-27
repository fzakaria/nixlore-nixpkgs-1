From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.10.0 -> 6.11.1
Date: Sat, 27 Apr 2024 18:37:30 +0000
Message-ID: <307073.c2081124796@nixpkgs.nixlore.dev>
In-Reply-To: <307073@nixpkgs.nixlore.dev>
References: <307073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307073#issuecomment-2081124796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested creating new project:
1) Ran:
 
```shell
NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:checooh/nixpkgs/update-stm32cubemx#stm32cubemx'
```
2) Pressed "File-New project..." in the main menu.
3) After dowloading some files, the "New Project" window opened. In "MCU/MPU Selector" entered "STM32F103C8T6" and selected it from the "MCUs/MPUs List" by double-clicking.
4) The main window has opened. Entered "Project Manager", entered project name "test", pressed "GENERATE CODE".
5) The program has required me to log in (turned out, I wasn't already), where I have observed some strange behavior - I had to click password field twice to move cursor to it, and also I wasn't able to click "Remember me". After moving the window, and clicking again, it finally worked. The code generated OK.
6) Closed the program and repeated all of the above to test, whether it's all working when I'm already logged in. Everything worked OK.

I have to note, that my installation (and subsequently, the contents of ~/.stm32cubemx directory) of stm32cubemx is very fresh, so maybe it has some effect on the functionality.
