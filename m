From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 16:00:07 +0000
Message-ID: <376799.rc1934158156@nixpkgs.nixlore.dev>
In-Reply-To: <376799.rc1929617823@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev> <376799.rc1929617823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#discussion_r1934158156
X-GitHub-Login: Defelo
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

Could you provide the build logs please?
