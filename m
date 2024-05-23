From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxctl: 4.3.5 -> 4.4.2
Date: Thu, 23 May 2024 22:24:28 +0000
Message-ID: <313426.rc1612404288@nixpkgs.nixlore.dev>
In-Reply-To: <313426.patch.4fab21b93931@nixpkgs.nixlore.dev>
References: <313426@nixpkgs.nixlore.dev> <313426.patch.4fab21b93931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313426#discussion_r1612404288
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/roxctl/default.nix b/pkgs/applications/networking/cluster/roxctl/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "4.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "stackrox";
>      repo = "stackrox";
>      rev = version;
> -    sha256 = "sha256-zTZ03Qtb3ndBf1MunhYS8rzPReExzEPGxCh1JexkwuA=";
> +    sha256 = "sha256-NDVY7XCbwzaLGthudqZy/lMgpO8XzmSHBSmNqkvzSpY=";

```suggestion
    sha256 = "sha256-OHDQr83EQn0qjObuzldRAa9fDv1itqipkDRcKdt3kxg=";
```
