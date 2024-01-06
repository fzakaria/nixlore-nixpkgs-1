From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-wrapped: init at 0.1.1
Date: Sat, 06 Jan 2024 12:59:59 +0000
Message-ID: <278998.rc1443752224@nixpkgs.nixlore.dev>
In-Reply-To: <278998.rc1443496716@nixpkgs.nixlore.dev>
References: <278998@nixpkgs.nixlore.dev> <278998.rc1443496716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278998#discussion_r1443752224
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-unwrapped/package.nix b/pkgs/by-name/cm/cmd-unwrapped/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoSha256 = "sha256-i6LgLvLMDF696Tpn4yVA1XNuaTrABLVg3SgclHBq6Go=";
> +
> +  meta = with lib; {
> +    description = "Find out what the past year looks like in commandline";
> +    homepage = "https://github.com/YiNNx/cmd-wrapped";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

There are darwin binaries in https://github.com/YiNNx/cmd-wrapped/releases/tag/0.1.1, so certainly not `platforms.linux`. For Rust packages, `meta.platforms` already has a default value, so I'll just use that.
