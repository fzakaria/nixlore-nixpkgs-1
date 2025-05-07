From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Wed, 07 May 2025 17:32:52 +0000
Message-ID: <404991.rc2078139698@nixpkgs.nixlore.dev>
In-Reply-To: <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2078139698
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  vendorHash = "sha256-GOko8nboj7eN4W84dqP3yLD6jK7GA0bANV0Tj+1GpgY=";
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
> +  patches = [ ./compgen.patch ];

maybe it doesn't make sense to patch this in, but not having tab completion is really annoying and it's a one-line change so hopefully upstream just lands it?
