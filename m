From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 16:24:04 +0000
Message-ID: <376799.rc1934199543@nixpkgs.nixlore.dev>
In-Reply-To: <376799.rc1929617823@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev> <376799.rc1929617823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#discussion_r1934199543
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = bento;
> +    command = "bento --version";
> +    version = ''
> +      Version:
> +      Date:
> +    '';
> +  };

Sorry for that, it builds just fine, I messed up the third ldFlag. a typo on the repo.
