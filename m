From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Thu, 16 Jan 2025 17:23:13 +0000
Message-ID: <374312.rc1918930272@nixpkgs.nixlore.dev>
In-Reply-To: <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1918930272
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  pname = "hoarder";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "hoarder-app";
> +    repo = "hoarder";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-3xgpiqq+BV0a/OlcQiGDt59fYNF+zP0+HPeBCRiZj48=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-3xgpiqq+BV0a/OlcQiGDt59fYNF+zP0+HPeBCRiZj48=";
```
