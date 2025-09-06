From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make platform extraConfig injection opt-out
Date: Sat, 06 Sep 2025 11:44:19 +0000
Message-ID: <413059.c3261931963@nixpkgs.nixlore.dev>
In-Reply-To: <413059@nixpkgs.nixlore.dev>
References: <413059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413059#issuecomment-3261931963
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do neither have the capacity nor the hardware to properly vet all of these.

In total this is about 10 different platforms, of which I have access to two (`armv7l-hf-multiplatform` and `aarch64-multiplatform`. I'm not sure what

> moved to generic config

refers to, but I'd like to note that I do not approve of putting these into `pkgs/os-specific/linux/kernel/generic.nix`. `pkgs/os-specific/linux/kernel/common-config.nix` instead could be a good place?
