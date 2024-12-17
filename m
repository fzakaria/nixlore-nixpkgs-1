From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchaudio-osx: init at 1.2.2
Date: Tue, 17 Dec 2024 21:54:24 +0000
Message-ID: <365581.rc1889276614@nixpkgs.nixlore.dev>
In-Reply-To: <365581.patch.1af4af87cb1e@nixpkgs.nixlore.dev>
References: <365581@nixpkgs.nixlore.dev> <365581.patch.1af4af87cb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365581#discussion_r1889276614
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "sha256-AZJn5kHK/al94ONfIHcG+W0jyMfgdJkIngN+PVj+I44=";
> +  };
> +
> +  buildInputs = [ xcodebuild ];
> +
> +  nativeBuildInputs = [ xcbuildHook ];
> +
> +  postPatch = ''

This kind of a patch would probably fit better in a local git diff file added to `patches` with a comment linking to the upstream PR
