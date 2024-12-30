From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] text-engine: 0.1.1 -> 0.1.1-unstable-2024-09-16
Date: Mon, 30 Dec 2024 14:44:48 +0000
Message-ID: <369058.rc1899591329@nixpkgs.nixlore.dev>
In-Reply-To: <369058.patch.25ba6fc46300@nixpkgs.nixlore.dev>
References: <369058@nixpkgs.nixlore.dev> <369058.patch.25ba6fc46300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369058#discussion_r1899591329
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/text-engine/package.nix b/pkgs/by-name/te/text-engine/package.nix
> @@ -1,33 +1,36 @@
> [...]
>  
>    patches = [
> -    # Fixes build with newer versions of clang
>      (fetchpatch {
> -      url = "https://github.com/mjakeman/text-engine/commit/749c94d853c0b0e29e79a1b270ec61947b65c319.patch";
> -      hash = "sha256-vs/a8IBovArw8tc1ZLUsaDHRVyA71KMB1NGENOKNOdk=";
> +      name = "remove-json-glib-dependency";
> +      url = "https://patch-diff.githubusercontent.com/raw/mjakeman/text-engine/pull/42.patch";

This URL is not stable until the PR is merged.
