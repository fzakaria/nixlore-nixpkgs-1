From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Tue, 14 Oct 2025 12:38:21 +0000
Message-ID: <402425.rc2429010841@nixpkgs.nixlore.dev>
In-Reply-To: <402425.patch.9313eeb1fd22@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev> <402425.patch.9313eeb1fd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2429010841
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-gf/package.nix b/pkgs/by-name/go/goframe-gf/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +let
> +  pname = "gf";
> +  version = "2.9.3";
> +
> +  finalAttrs = {

Why? What's the point of moving the attribute set here? Just use the function call as normal. You shouldn't need a `let..in` binding here at all.
