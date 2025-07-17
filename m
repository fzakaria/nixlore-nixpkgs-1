From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.18.1 -> 0.19.1
Date: Thu, 17 Jul 2025 13:09:01 +0000
Message-ID: <423986.rc2213305197@nixpkgs.nixlore.dev>
In-Reply-To: <423986.patch.bc122c4fab1e@nixpkgs.nixlore.dev>
References: <423986@nixpkgs.nixlore.dev> <423986.patch.bc122c4fab1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423986#discussion_r2213305197
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -38,6 +38,7 @@ rustPlatform.buildRustPackage rec {
>      # "error reading DNS system conf: No such file or directory (os error 2)" } }
>      "--skip=archive::wayback::tests::wayback_suggestion"
>      "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"

FYI: These wayback tests no longer exist. I've rewritten them to be no longer flaky. You could still skip `wayback_api_no_breaking_changes` if you really want but it shouldn't be necessary either.
