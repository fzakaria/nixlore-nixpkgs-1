From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speed-cloudflare-cli: init at 2.0.3-unstable-2024-05-15
Date: Fri, 04 Apr 2025 19:30:38 +0000
Message-ID: <394982.rc2029332426@nixpkgs.nixlore.dev>
In-Reply-To: <394982.r2743928441@nixpkgs.nixlore.dev>
References: <394982@nixpkgs.nixlore.dev> <394982.r2743928441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394982#discussion_r2029332426
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedtest-cloudflare-cli/package.nix b/pkgs/by-name/sp/speedtest-cloudflare-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  nodejs,
> +}:
> +stdenv.mkDerivation {
> +  pname = "speed-cloudflare-cli";
> +  version = "2.0.3";

```suggestion
  version = "2.0.3-unstable-2025-04-04";
```
