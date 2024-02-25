From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neatvnc: 0.7.2 -> 0.8.0
Date: Sun, 25 Feb 2024 13:01:37 +0000
Message-ID: <291354.rc1501816785@nixpkgs.nixlore.dev>
In-Reply-To: <291354.patch.f22e87469615@nixpkgs.nixlore.dev>
References: <291354@nixpkgs.nixlore.dev> <291354.patch.f22e87469615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291354#discussion_r1501816785
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/neatvnc/default.nix b/pkgs/development/libraries/neatvnc/default.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "any1";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-S2LMD15MYd/t/Z8B1OQ0hVrZQLR6Gf4LB45mhmDwblg=";
> +    sha256 = "sha256-BArEaQa+CNGzIoENsZSj9seFx9qdCLWiejh6EvpTch8=";

```suggestion
    hash = "sha256-BArEaQa+CNGzIoENsZSj9seFx9qdCLWiejh6EvpTch8=";
```
