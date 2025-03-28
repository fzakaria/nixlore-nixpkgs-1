From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriametrics: 1.112.0 -> 1.113.0
Date: Fri, 28 Mar 2025 16:26:59 +0000
Message-ID: <388714.rc2018981561@nixpkgs.nixlore.dev>
In-Reply-To: <388714.patch.52e3404fdcfa@nixpkgs.nixlore.dev>
References: <388714@nixpkgs.nixlore.dev> <388714.patch.52e3404fdcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388714#discussion_r2018981561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -14,13 +14,13 @@
> [...]
>    pname = "VictoriaMetrics";
> -  version = "1.112.0";
> +  version = "1.113.0";
>  
>    src = fetchFromGitHub {
>      owner = "VictoriaMetrics";
>      repo = "VictoriaMetrics";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
