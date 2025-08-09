From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] easysnap: 0-unstable-2022-06-03 -> 0-unstable-2025-05-20
Date: Sat, 09 Aug 2025 09:01:30 +0000
Message-ID: <409152.rc2264614243@nixpkgs.nixlore.dev>
In-Reply-To: <409152.patch.9e99dd7749f5@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev> <409152.patch.9e99dd7749f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152#discussion_r2264614243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
> @@ -7,13 +7,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "sjau";
>      repo = "easysnap";
> -    rev = "5f961442315a6f7eb8ca5b705bd52fe1e6d7dc42";
> -    sha256 = "sha256-jiKdpwuw0Oil0sxUr/3KJ6Nbfxh8DvBei0yy0nRM+Vs=";
> +    rev = "f9b2b65e5469f295bdd9515d464ce709c969c95a";
> +    sha256 = "sha256-+1zXypl3fcF2Y/VnLBz+T8Mf94Eu7bqnqoHEjIUpy+U=";

```suggestion
    hash = "sha256-+1zXypl3fcF2Y/VnLBz+T8Mf94Eu7bqnqoHEjIUpy+U=";
```
use hash when sri hash
