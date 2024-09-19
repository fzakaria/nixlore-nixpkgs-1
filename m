From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autopair: 1.0 -> 1.0-unstable-2024-07-14
Date: Thu, 19 Sep 2024 20:41:57 +0000
Message-ID: <340743.rc1767566290@nixpkgs.nixlore.dev>
In-Reply-To: <340743.rc1767560007@nixpkgs.nixlore.dev>
References: <340743@nixpkgs.nixlore.dev> <340743.rc1767560007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340743#discussion_r1767566290
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-autopair/default.nix b/pkgs/shells/zsh/zsh-autopair/default.nix
> @@ -2,17 +2,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "zsh-autopair";
> -  version = "1.0";
> +  version = "2024-07-14";

@pbsds Why would we set it to unstable ? No tags where released since the v1.0 and commits are still being created. It would be kinda awkward to see a unstable version where the repository itself doesn't "tag" it as so. IMO
