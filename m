From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Thu, 14 Nov 2024 02:50:55 +0000
Message-ID: <353921.rc1841491291@nixpkgs.nixlore.dev>
In-Reply-To: <353921.patch.6bd22a9174b1@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.patch.6bd22a9174b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1841491291
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloragw-2g4/package.nix b/pkgs/by-name/li/libloragw-2g4/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "libloragw-2g4";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Lora-net";
> +    repo = "gateway_2g4_hal";
> +    rev = "f14f5cf2e4caf3789bc32159fba5c10363166591";

```suggestion
    rev = "refs/tags/v${version}";
```
