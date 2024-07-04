From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: 1.4.16 -> 1.4.17
Date: Thu, 04 Jul 2024 09:53:44 +0000
Message-ID: <314094.rc1665460412@nixpkgs.nixlore.dev>
In-Reply-To: <314094.patch.8d0b49053870@nixpkgs.nixlore.dev>
References: <314094@nixpkgs.nixlore.dev> <314094.patch.8d0b49053870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314094#discussion_r1665460412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
> @@ -8,13 +8,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "s2n-tls";
> -  version = "1.4.16";
> +  version = "1.4.17";
>  
>    src = fetchFromGitHub {
>      owner = "aws";
>      repo = pname;

```suggestion
    repo = "s2n-tls";
```
