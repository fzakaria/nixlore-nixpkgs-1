From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 23:06:14 +0000
Message-ID: <341980.rc1760381016@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759981982@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759981982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1760381016
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -38,12 +38,11 @@ let
>    trezor-common = fetchFromGitHub {
>      owner = "trezor";
>      repo = "trezor-common";
> -    rev = "bc28c316d05bf1e9ebfe3d7df1ab25831d98d168";
> -    hash = "sha256-F1Hf1WwHqXMd/5OWrdkpomszACTozDuC7DQXW3p6248=";
> +    rev = "3a631b730bb6f91c27d41360b9b4ec063352593b";

bc28 is used in master. I should have paid more attention and used the one from the tagged version, but it doesn't seem to be a problem.
