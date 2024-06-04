From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: init at 0.5
Date: Tue, 04 Jun 2024 22:32:33 +0000
Message-ID: <316920.rc1626673953@nixpkgs.nixlore.dev>
In-Reply-To: <316920.patch.1a00c7665948@nixpkgs.nixlore.dev>
References: <316920@nixpkgs.nixlore.dev> <316920.patch.1a00c7665948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316920#discussion_r1626673953
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "LPCNet";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "drowe67";
> +    repo = "LPCNet";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-9VxPD5GAIymr9TOAZmL69y+bcGAkdIJ6//EIeHDX9AQ=";

```suggestion
    hash = "sha256-9VxPD5GAIymr9TOAZmL69y+bcGAkdIJ6//EIeHDX9AQ=";
```
