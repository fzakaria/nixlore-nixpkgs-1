From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Mon, 08 Sep 2025 13:20:49 +0000
Message-ID: <424406.rc2330231191@nixpkgs.nixlore.dev>
In-Reply-To: <424406.rc2328639225@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.rc2328639225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2330231191
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-BeDhq+963G7OA164HcBJ8njfwPhRbMxPuckk7V538WI=";
> +  };
> +
> +  vendorHash = "sha256-8/SVOWMoCfeiuH2As2cC/HLRs1WQIQ4/Ko1olXDq6bo=";
> +
> +  postPatch = ''
> +    cd ./server/web/templates
> +    ${templFoks}/bin/templ generate

> Can't this be fixed by putting it into nativeBuildInputs?

that would also be an option, but then you can't specify an absolute path for the tool, just `templ generate`
