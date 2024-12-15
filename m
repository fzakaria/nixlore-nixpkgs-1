From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zathura: 0.5.8 -> 0.5.11
Date: Sun, 15 Dec 2024 04:23:50 +0000
Message-ID: <365255.rc1885484505@nixpkgs.nixlore.dev>
In-Reply-To: <365255.patch.ad3fc738de5f@nixpkgs.nixlore.dev>
References: <365255@nixpkgs.nixlore.dev> <365255.patch.ad3fc738de5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365255#discussion_r1885484505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
> @@ -19,19 +19,16 @@
> [...]
>  
> -  src = fetchFromGitLab {
> -    domain = "git.pwmt.org";
> -    owner = "pwmt";
> -    repo = "girara";
> -    rev = version;
> -    hash = "sha256-/bJXdLXksTxUFC3w7zuBZY6Zh7tJxUJVbS87ENDQbDE=";
> +  src = fetchzip {

If we fetch a tarball then please
```suggestion
  src = fetchurl {
```
