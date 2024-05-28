From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 18:07:40 +0000
Message-ID: <315257.rc1617709468@nixpkgs.nixlore.dev>
In-Reply-To: <315257.rc1616680200@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.rc1616680200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1617709468
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
> +  enableVncRenderer ? false,
> +  unfreeEnableDiscord ? false,
> +  unfreeEnableRoms ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "PCBox";

The link you send says this just below where it talks about using the upstream name.

https://github.com/NixOS/nixpkgs/blob/bbead9b11887dda398e832ca85ffa898db30d3d3/pkgs/README.md?plain=1#L347
