From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polarity: init at unstable-2024-06-28
Date: Sat, 29 Jun 2024 19:08:53 +0000
Message-ID: <323373.rc1659964044@nixpkgs.nixlore.dev>
In-Reply-To: <323373.patch.fc377c78fae4@nixpkgs.nixlore.dev>
References: <323373@nixpkgs.nixlore.dev> <323373.patch.fc377c78fae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323373#discussion_r1659964044
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "polarity";
> +  version = "unstable-2024-06-28";

`0-unstable-2024-06-28` unless there happened actual releases.
