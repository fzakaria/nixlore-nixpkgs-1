From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granted: 0.37.0 -> 0.38.0
Date: Tue, 04 Mar 2025 03:47:52 +0000
Message-ID: <386691.rc1978562471@nixpkgs.nixlore.dev>
In-Reply-To: <386691.rc1977769463@nixpkgs.nixlore.dev>
References: <386691@nixpkgs.nixlore.dev> <386691.rc1977769463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386691#discussion_r1978562471
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -14,16 +14,16 @@
> [...]
>  buildGoModule rec {
>    pname = "granted";
> -  version = "0.37.0";
> +  version = "0.38.0";
>  
>    src = fetchFromGitHub {
>      owner = "common-fate";
>      repo = pname;

@ambroisie While I agree with you, this is @r-ryantm (a bot). Could this be done in a separate PR and let the auto-update go ahead?
