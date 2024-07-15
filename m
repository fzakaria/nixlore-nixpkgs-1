From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.free-proxy: correct src and dependencies
Date: Mon, 15 Jul 2024 16:26:39 +0000
Message-ID: <327014.rc1678101640@nixpkgs.nixlore.dev>
In-Reply-To: <327014.patch.b8c330e598b2@nixpkgs.nixlore.dev>
References: <327014@nixpkgs.nixlore.dev> <327014.patch.b8c330e598b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327014#discussion_r1678101640
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -13,15 +14,16 @@ buildPythonPackage rec {
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "jundymerk";
> +    owner = "jundymek";
>      repo = "free-proxy";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
> +    rev = "6faf092b0bd66b5004dc2dd67f8272c311c61bbb";

It's just nurl. You don't have to
