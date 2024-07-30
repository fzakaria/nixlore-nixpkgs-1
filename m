From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Tue, 30 Jul 2024 21:09:46 +0000
Message-ID: <325566.rc1697599781@nixpkgs.nixlore.dev>
In-Reply-To: <325566.rc1697573170@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev> <325566.rc1697573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#discussion_r1697599781
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
> @@ -1,29 +1,57 @@
> [...]
> -    owner  = "mydumper";
> -    repo = "mydumper";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-qyJGnrBOElQ3s2VoOWfW1luacd33haanmzKidMBgCpc=";
> +    owner = "
> +    mydumper ";
> +    repo = "
> +    mydumper ";

whoops, thanks
