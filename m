From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Thu, 15 Feb 2024 13:24:18 +0000
Message-ID: <283610.rc1491004338@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1882755942@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1882755942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1491004338
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +buildDotnetModule {
> +  pname = "lubelog";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "hargata";
> +    repo = "lubelog";
> +    rev = "f0869c741f1bd5e45fdeda8b518d625ae0b8d2f5";

```suggestion
    rev = "v${version}";
```
