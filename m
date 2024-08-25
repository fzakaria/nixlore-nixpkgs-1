From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-d2: add comment for disabling tests
Date: Sun, 25 Aug 2024 21:05:40 +0000
Message-ID: <337327.rc1730430800@nixpkgs.nixlore.dev>
In-Reply-To: <337327.patch.cef0e103c71d@nixpkgs.nixlore.dev>
References: <337327@nixpkgs.nixlore.dev> <337327.patch.cef0e103c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337327#discussion_r1730430800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
> @@ -17,6 +17,7 @@ rustPlatform.buildRustPackage rec {
>    };
>  
>    cargoHash = "sha256-lZ92vvRYXEBMx6ka8RP1wXctf73QNp5rNE8n7O96AEc=";
> +  # disabling tests because integration tests don't pass

But why don't they pass? What's the error?
