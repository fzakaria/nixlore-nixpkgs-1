From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Sat, 14 Jun 2025 13:25:52 +0000
Message-ID: <408563.rc2146943469@nixpkgs.nixlore.dev>
In-Reply-To: <408563.patch.0b85c9cc8cbe@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev> <408563.patch.0b85c9cc8cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2146943469
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote/package.nix b/pkgs/by-name/op/openinfraquote/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontStrip = stdenv.hostPlatform.isDarwin;
> +
> +  unpackPhase = ''

Unfortunately yes, otherwise I get `> unpacker appears to have produced no directories`
