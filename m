From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 20:06:29 +0000
Message-ID: <341980.rc1760312321@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759981982@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759981982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1760312321
X-GitHub-Login: philipmw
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

Thanks. By your instructions, I see it's at commit `bff7`, as you said in "are pinned at this commit, which is much older." It's four years old! But then I still don't understand how we arrived at commit `bc28`, which you wrote "is the commit upstream is using". Can you clarify where `bc28` came from?
