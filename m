From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 24.02.2 -> 24.05
Date: Thu, 06 Jun 2024 11:53:40 +0000
Message-ID: <317693.rc1629380021@nixpkgs.nixlore.dev>
In-Reply-To: <317693.patch.fa4cc0e1f3ba@nixpkgs.nixlore.dev>
References: <317693@nixpkgs.nixlore.dev> <317693.patch.fa4cc0e1f3ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317693#discussion_r1629380021
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -16,17 +16,18 @@
> [...]
>    pname = "clightning";
> -  version = "24.02.2";
> +  version = "24.05";
>  
>    src = fetchurl {
>      url = "https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip";
> -    sha256 = "sha256-KQS/4VmUxJkNpvPcxL5Up9f25leiPzvi2AiKuzRQmDo=";
> +    sha256 = "sha256-FD7JFM80wrruqBWjYnJHZh2f2GZJ6XDQmUQ0XetnWBg=";

```suggestion
    hash = "sha256-FD7JFM80wrruqBWjYnJHZh2f2GZJ6XDQmUQ0XetnWBg=";
```
