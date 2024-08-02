From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Fri, 02 Aug 2024 06:21:20 +0000
Message-ID: <331587.rc1701339043@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r1701339043
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  owner = "eldadru";
> +  pname = "ksniff";
> +  version = "1.6.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/ksniff.zip";
> +    sha256 = "sha256-xZtcnqhNbLdxCW8SRskZtxOJ+dQjToWPSSkgiVflYf0=";

```suggestion
    hash = "sha256-xZtcnqhNbLdxCW8SRskZtxOJ+dQjToWPSSkgiVflYf0=";
```
