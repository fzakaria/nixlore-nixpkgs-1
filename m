From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.18.1 -> 0.19.1
Date: Thu, 17 Jul 2025 15:03:46 +0000
Message-ID: <423986.rc2213605499@nixpkgs.nixlore.dev>
In-Reply-To: <423986.rc2213305197@nixpkgs.nixlore.dev>
References: <423986@nixpkgs.nixlore.dev> <423986.rc2213305197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423986#discussion_r2213605499
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -38,6 +38,7 @@ rustPlatform.buildRustPackage rec {
>      # "error reading DNS system conf: No such file or directory (os error 2)" } }
>      "--skip=archive::wayback::tests::wayback_suggestion"
>      "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"

> Might depend on the environment it's run on.

In the nix sandbox, there is no way to resolve DNS requests, so any such try will fail.
