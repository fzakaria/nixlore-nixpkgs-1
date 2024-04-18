From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{matchpy,uarray}: unbreak
Date: Thu, 18 Apr 2024 10:24:33 +0000
Message-ID: <305016.rc1570442745@nixpkgs.nixlore.dev>
In-Reply-To: <305016.patch.19777c0e96ab@nixpkgs.nixlore.dev>
References: <305016@nixpkgs.nixlore.dev> <305016.patch.19777c0e96ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305016#discussion_r1570442745
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
> @@ -12,25 +14,17 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "Quansight-Labs";
>      repo = pname;
>      rev = version;
> -    sha256 = "1x2jp7w2wmn2awyv05xs0frpq0fa0rprwcxyg72wgiss0bnzxnhm";
> +    sha256 = "sha256-wTKqOw64b+/kdZpSYLwCJATOuo807BWCtVHB4pH58fY=";

```suggestion
    hash = "sha256-wTKqOw64b+/kdZpSYLwCJATOuo807BWCtVHB4pH58fY=";
```

i know its annoying, but bit by bit
