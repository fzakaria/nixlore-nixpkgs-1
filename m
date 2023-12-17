From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 17 Dec 2023 12:09:05 +0000
Message-ID: <271885.rc1429140850@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1429140683@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1429140683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1429140850
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +    NODE_ENV = "production";
> +    NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +    npmInstallFlags = [ "--include=dev" ];
> +  };
> +
> +  python = python3.override {

With this change i believe many of the `final` below can be turned into `prev`
