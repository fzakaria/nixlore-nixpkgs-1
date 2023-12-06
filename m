From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Wed, 06 Dec 2023 15:50:53 +0000
Message-ID: <272322.rc1417569010@nixpkgs.nixlore.dev>
In-Reply-To: <272322.rc1417492001@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev> <272322.rc1417492001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#discussion_r1417569010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -112,7 +112,11 @@ rustPlatform.buildRustPackage rec {
>      description = "A hardware-accelerated GPU terminal emulator powered by WebGPU";
>      homepage = "https://raphamorim.io/rio";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ otavio oluceps ];
> +    maintainers = with lib.maintainers; [

Sorry.

The commit in which you modified `maintainers-list.nix` should contain nothing else.
