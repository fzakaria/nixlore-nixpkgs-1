From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Sat, 04 Oct 2025 07:19:23 +0000
Message-ID: <370942.c3367986494@nixpkgs.nixlore.dev>
In-Reply-To: <370942@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#issuecomment-3367986494
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `stl-thumb` work correctly for you, if you install it locally? I'm asking because I've used your `package.nix` (with the patch from @marcusramberg ) to install `stl-thumb` locally and while it seems to work, all generated PNGs are empty. E.g. the command
```
stl-thumb -s 512 file.stl file.png
```
generates a 1.1 KB file showing only the transparent background. I made sure to test with STLs that are working correctly on my ubuntu machine.
