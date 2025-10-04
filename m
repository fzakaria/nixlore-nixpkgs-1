From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sat, 04 Oct 2025 13:16:29 +0000
Message-ID: <424406.rc2403970556@nixpkgs.nixlore.dev>
In-Reply-To: <424406.rc2328639225@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.rc2328639225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2403970556
X-GitHub-Login: JohnRTitor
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

CC @terrorbyte
