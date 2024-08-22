From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.40.8 -> 1.42.0
Date: Thu, 22 Aug 2024 18:58:09 +0000
Message-ID: <332797.rc1727663950@nixpkgs.nixlore.dev>
In-Reply-To: <332797.rc1725705443@nixpkgs.nixlore.dev>
References: <332797@nixpkgs.nixlore.dev> <332797.rc1725705443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332797#discussion_r1727663950
X-GitHub-Login: malob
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

Thanks, good catch, missed that during a merge.
