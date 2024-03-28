From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Thu, 28 Mar 2024 09:33:04 +0000
Message-ID: <298662.c2024767262@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2024767262
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added steam to my system and switched. It seems to be working.
After an update dialog, I get a login dialog.
``` sh
  \\  \\ //     myname@mysystem
 ==\\__\\/ //   --------- 
   //   \\//    OS: NixOS x86_64 
==//     //==   Host: LENOVO 21FAS0PU00 
 //\\___//      Kernel: 6.7.10 
// /\\  \\==    Uptime: 1 day, 29 mins 
  // \\  \\     Packages: 1124 (nix-system), 2231 (nix-user) 
                Shell: zsh 5.9 
                Resolution: 3840x2400 
                WM: sway 
                Theme: Breeze [GTK2/3] 
                Icons: Papirus [GTK2/3] 
                Terminal: foot 
                CPU: 13th Gen Intel i9-13950HX (32) @ 5.300GHz 
                GPU: Intel Raptor Lake-S UHD Graphics 
                Memory: 50.38GiB / 125.45GiB (40%) 
```
I'm currently not using the Nvidia, it's on a specialisation for offload
