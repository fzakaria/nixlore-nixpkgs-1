From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: 5.3.1 -> 0.7.0 with fixed update script
Date: Mon, 24 Feb 2025 12:46:45 +0000
Message-ID: <384225.rc1967578891@nixpkgs.nixlore.dev>
In-Reply-To: <384225.patch.e4839ebb6060@nixpkgs.nixlore.dev>
References: <384225@nixpkgs.nixlore.dev> <384225.patch.e4839ebb6060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384225#discussion_r1967578891
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema/package.nix b/pkgs/by-name/js/jsonschema/package.nix
> @@ -29,7 +32,7 @@ buildGoModule rec {
>    meta = {
>      description = "JSON schema compilation and validation";
>      homepage = "https://github.com/santhosh-tekuri/jsonschema";
> -    changelog = "https://github.com/santhosh-tekuri/jsonschema/releases/tag/v${version}";
> +    changelog = "https://github.com/santhosh-tekuri/jsonschema/releases/tag/${src.tag}";

Should I avoid this pattern even if not using `finalAttrs`? https://github.com/NixOS/nixpkgs/issues/367739
