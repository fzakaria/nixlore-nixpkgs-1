From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koruri: init at 20210720
Date: Sat, 30 Mar 2024 14:49:32 +0000
Message-ID: <297950.rc1545414565@nixpkgs.nixlore.dev>
In-Reply-To: <297950.rc1536273195@nixpkgs.nixlore.dev>
References: <297950@nixpkgs.nixlore.dev> <297950.rc1536273195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297950#discussion_r1545414565
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koruri/package.nix b/pkgs/by-name/ko/koruri/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "koruri";
> +  version = "20210720";
> +
> +  src = fetchFromGitHub {
> +    owner = "Koruri";
> +    repo = "Koruri";
> +    rev = "6e173461858616f7b701b8e297b3e408ae224c7f";

It seems safe to write as follows:
```nix
rev = version;
```
