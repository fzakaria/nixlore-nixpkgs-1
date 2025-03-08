From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sat, 08 Mar 2025 14:56:34 +0000
Message-ID: <388189.rc1986097201@nixpkgs.nixlore.dev>
In-Reply-To: <388189.patch.f7a0b1a49105@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev> <388189.patch.f7a0b1a49105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#discussion_r1986097201
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "0.10.12";
>  
>    src = fetchFromGitHub {
>      owner = "endless-sky";
>      repo = "endless-sky";
>      rev = "v${version}";
> -    sha256 = "sha256-FjQluOFU+fPr4/3WveScRRabDjD/bq8YmXvCU9w9yo8=";
> +    sha256 = "sha256-8082124478e4eaf1e795fc044f6e540804eded095d91fd2ff6a658c0d905f60c=";

```suggestion
    hash = "sha256-wulDRzYDteMsL7P18EOl0DiQUMbVaSyVpJ2kWyfAHdY=";
```
