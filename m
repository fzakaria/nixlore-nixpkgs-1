From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Mon, 30 Mar 2026 10:31:22 +0000
Message-ID: <370710.c4153954766@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-4153954766
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miguelpduarte 

Hey there :)
This should not be necessary with my module. If it is a workaround for a bug you found in my module, please open an issue on my fork. It is still being actively maintained. Do note, however, that it is not currently feature-complete (missing functionality afaik is mainly that CD rips and transcodes via ffmpeg don't work because I didn't get around to them yet [EDIT: I just remembered, parallel transcodes are not working yet and might not be implemented for a while, this is the biggest missing feature to me personally]). If you want something to "just work", you will probably be better off using docker to set up ARM. If you want to fiddle around with Nix, maybe contribute something, or a more secure setup (afaik the Docker only works in privileged mode, which means it is root-equivalent), then my module might be the right choice.

A majority of the changes I have made in my fork are now upstreamed, you can track the process here: https://github.com/automatic-ripping-machine/automatic-ripping-machine/issues/1482
