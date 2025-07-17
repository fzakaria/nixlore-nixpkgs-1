From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.18.1 -> 0.19.1
Date: Thu, 17 Jul 2025 14:55:08 +0000
Message-ID: <423986.rc2213582959@nixpkgs.nixlore.dev>
In-Reply-To: <423986.rc2213305197@nixpkgs.nixlore.dev>
References: <423986@nixpkgs.nixlore.dev> <423986.rc2213305197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423986#discussion_r2213582959
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -38,6 +38,7 @@ rustPlatform.buildRustPackage rec {
>      # "error reading DNS system conf: No such file or directory (os error 2)" } }
>      "--skip=archive::wayback::tests::wayback_suggestion"
>      "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"

Hmm that's an interesting error. Might depend on the environment it's run on. :thinking: 
But yes your suggestion makes a lot of sense. Can you create a PR for this?
