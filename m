From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 01 Oct 2024 10:39:32 +0000
Message-ID: <344225.rc1782540711@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1779906820@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1779906820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1782540711
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    keywords = [
> +      "Database"
> +      "SQL"
> +    ];
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

I agree that `finalAttrs` is better than `rec` and `let...in`. But is it better than just `let...in` with a clear separation of things and no "recursiveness"?
