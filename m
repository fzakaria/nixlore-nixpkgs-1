From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.40.8 -> 1.42.0
Date: Wed, 21 Aug 2024 20:17:29 +0000
Message-ID: <332797.rc1725705443@nixpkgs.nixlore.dev>
In-Reply-To: <332797.patch.b1fc96bb2b33@nixpkgs.nixlore.dev>
References: <332797@nixpkgs.nixlore.dev> <332797.patch.b1fc96bb2b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332797#discussion_r1725705443
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -68,10 +76,11 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      inline-snapshot
>      pytestCheckHook
> +    dirty-equals
> +    inline-snapshot

`inline-snapshot` was already in there.
