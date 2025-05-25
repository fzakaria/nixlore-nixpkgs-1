From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Sun, 25 May 2025 18:28:26 +0000
Message-ID: <410800.rc2106274014@nixpkgs.nixlore.dev>
In-Reply-To: <410800.rc2106272979@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev> <410800.rc2106272979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#discussion_r2106274014
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glight/package.nix b/pkgs/by-name/gl/glight/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ola
> +    protobuf # required by OLA with strictDeps
> +    libxml2
> +    boost
> +
> +    gsettings-desktop-schemas
> +  ];
> +

Oh right now I remember, nixpkgs-update doesn't work when the project isn't in Repology
