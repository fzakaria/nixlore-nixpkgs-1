From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: 1.0.1 -> 2.0.2
Date: Fri, 14 Feb 2025 08:12:11 +0000
Message-ID: <381932.rc1955717456@nixpkgs.nixlore.dev>
In-Reply-To: <381932.patch.4012dc66c081@nixpkgs.nixlore.dev>
References: <381932@nixpkgs.nixlore.dev> <381932.patch.4012dc66c081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381932#discussion_r1955717456
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volta/package.nix b/pkgs/by-name/vo/volta/package.nix
> @@ -9,23 +9,17 @@
> [...]
>    pname = "volta";
> -  version = "1.1.1";
> +  version = "2.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "volta-cli";
>      repo = "volta";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
