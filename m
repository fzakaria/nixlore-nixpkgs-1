From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimeters: init at 0.8.8
Date: Tue, 24 Oct 2023 04:43:08 +0000
Message-ID: <262773.rc1369624057@nixpkgs.nixlore.dev>
In-Reply-To: <262773.rc1368898139@nixpkgs.nixlore.dev>
References: <262773@nixpkgs.nixlore.dev> <262773.rc1368898139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262773#discussion_r1369624057
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimeters/package.nix b/pkgs/by-name/mi/minimeters/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "minimeters";
> +  version = "0.8.8";
> +
> +  src = requireFile {
> +    name = "MiniMeters-Linux-v0.8.8.zip";
> +    hash = "sha256-6Gi3Y1WWOyU5o/qwPTEV0MkbDnGm/n9P4GWQKM8v/iU=";
> +    url = ''https://directmusic.itch.io/minimeters (Legacy versions, extract "MiniMeters 0.8.8.zip")'';

I agree that'd be better. I'll do this, but it might be a while until I can.
