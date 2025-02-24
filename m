From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: 5.3.1 -> 0.7.0 with fixed update script
Date: Mon, 24 Feb 2025 18:01:44 +0000
Message-ID: <384225.rc1968147661@nixpkgs.nixlore.dev>
In-Reply-To: <384225.rc1967578891@nixpkgs.nixlore.dev>
References: <384225@nixpkgs.nixlore.dev> <384225.rc1967578891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384225#discussion_r1968147661
X-GitHub-Login: ibizaman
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

Sorry I’m not in the weeds of what’s going on here. I would say let’s go with the new consensus but… there is not one yet it seems? https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2678054539
