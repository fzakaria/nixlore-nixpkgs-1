From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2024.5.9 -> 2024.8.13
Date: Tue, 27 Aug 2024 07:42:05 +0000
Message-ID: <337584.rc1732310755@nixpkgs.nixlore.dev>
In-Reply-To: <337584.patch.34f6ab6f0b4b@nixpkgs.nixlore.dev>
References: <337584@nixpkgs.nixlore.dev> <337584.patch.34f6ab6f0b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337584#discussion_r1732310755
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mise/default.nix b/pkgs/tools/misc/mise/default.nix
> @@ -55,6 +60,10 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # Requires .git directory to be present
>      "--skip=cli::plugins::ls::tests::test_plugin_list_urls"
> +    # Requires .git directory to be present

minor: I think one such comment is enough 😄
