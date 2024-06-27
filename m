From: "whazor" <whazor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenGamepadUI
Date: Thu, 27 Jun 2024 17:46:50 +0000
Message-ID: <292079.c2195305000@nixpkgs.nixlore.dev>
In-Reply-To: <292079@nixpkgs.nixlore.dev>
References: <292079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292079#issuecomment-2195305000
X-GitHub-Login: whazor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have an example of building a Godot game with Nix?

I did an attempt: https://gist.github.com/whazor/89a1c22ad7ad526eb33004f13be53a23

But I got stuck after trying to link the dynamic libraries:
```
libfontconfig.so.1: cannot open shared object file: No such file or directory
ERROR: Corrupted header in binary project.binary (not ECFG).
   at: _load_settings_binary (core/config/project_settings.cpp:696)
ERROR: Couldn't load file 'res://project.binary', error code 16.
   at: _load_settings_text_or_binary (core/config/project_settings.cpp:783)
Error: Couldn't load project data at path ".". Is the .pck file missing?
If you've renamed the executable, the associated .pck file should also be renamed to match the executable's name (without the extension).
Error: Couldn't load project data at path ".". Is the .pck file missing?
If you've renamed the executable, the associated .pck file should also be renamed to match the executable's name (without the extension).
```

Edit: I hereby give permission for anyone to take over the gist into a PR.
