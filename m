From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Mon, 04 Nov 2024 15:37:54 +0000
Message-ID: <353372.c2455039165@nixpkgs.nixlore.dev>
In-Reply-To: <353372@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#issuecomment-2455039165
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't played in a while,  but it seems the "?" keybinding menu and the Y/N confirmation prompt are broken? Is this because of the specific git version upstream is broken or something in NixOS?

`nix-build -A cataclysmDDA.git.curses`

`./result/bin/cataclysm`


![image](https://github.com/user-attachments/assets/11dc80c3-4939-40ab-ba5e-703d7661c706)
![image](https://github.com/user-attachments/assets/44b5f503-bbb8-4469-8c43-40a4b7f817da)
