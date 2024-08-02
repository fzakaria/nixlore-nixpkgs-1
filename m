From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: use python311
Date: Fri, 02 Aug 2024 16:22:58 +0000
Message-ID: <331621.rc1702067562@nixpkgs.nixlore.dev>
In-Reply-To: <331621.rc1701055357@nixpkgs.nixlore.dev>
References: <331621@nixpkgs.nixlore.dev> <331621.rc1701055357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331621#discussion_r1702067562
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/guake/default.nix b/pkgs/applications/terminal-emulators/guake/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , fetchFromGitHub
>  , fetchpatch
> -, python3
> +, python311

Implemented in latest push!
