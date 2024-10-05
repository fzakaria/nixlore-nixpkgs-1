From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Sat, 05 Oct 2024 13:39:20 +0000
Message-ID: <345558.rc1788597452@nixpkgs.nixlore.dev>
In-Reply-To: <345558.rc1785396005@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.rc1785396005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1788597452
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "stdoutisatty";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lilydjwg";
> +    repo = finalAttrs.pname;

Actually it's fine wot use finalAttrs.version in rev. Just avoid pname is enough.
