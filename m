From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: init at 0.3.6
Date: Sun, 09 Jun 2024 21:25:05 +0000
Message-ID: <318623.rc1632395187@nixpkgs.nixlore.dev>
In-Reply-To: <318623.rc1632394806@nixpkgs.nixlore.dev>
References: <318623@nixpkgs.nixlore.dev> <318623.rc1632394806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318623#discussion_r1632395187
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  cmake,
> +  python3,
> +  withDynarec ? (
> +    stdenv.hostPlatform.isAarch32
> +  ),

No, sorry. It did that in `box64` since that had a list of `||`'d options here, and I didn't re-run the formatter here after reducing this. Let me fix this.
