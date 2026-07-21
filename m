From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuvc: clean up & unstable-2020-11-29 -> 0.0.7-unstable-2024-03-05
Date: Tue, 21 Jul 2026 17:01:31 +0000
Message-ID: <422310.rc3624108895@nixpkgs.nixlore.dev>
In-Reply-To: <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
References: <422310@nixpkgs.nixlore.dev> <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422310#discussion_r3624108895
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation {

Shouldn't we use `finalAttrs`, although might be in a way pointless given `version` isn't used in `src`, and `pname == src.owner == src.repo`.
