From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check-shell,lib-tests}: use cachix and avoid rebuilds on maintainers-only changes
Date: Sat, 31 May 2025 15:29:38 +0000
Message-ID: <412664.rc2117963519@nixpkgs.nixlore.dev>
In-Reply-To: <412664.patch.a7f4e0f9ae31@nixpkgs.nixlore.dev>
References: <412664@nixpkgs.nixlore.dev> <412664.patch.a7f4e0f9ae31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412664#discussion_r2117963519
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -19,14 +19,6 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>      buildInputs = [
>        (import ./check-eval.nix)
>        (import ./fetchers.nix)
> -      (import ./maintainers.nix {

Agree that losing this test coverage isn't a huge deal.
