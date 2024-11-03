From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sun, 03 Nov 2024 23:54:16 +0000
Message-ID: <326102.rc1827096721@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1827096721
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      extraConfig = {
> +        "GenericName[en]" = "Computer network simulator";
> +        "GenericName[de]" = "Computer-Netzwerksimulator";
> +        "Comment[en]" = "A computer network simulator for secondary schools";
> +        "Comment[de]" = "Ein Computer-Netzwerksimulator für Bildungszwecke";
> +      };
> +    })
> +  ];

Can we fetch the desktop file from upstream's GitLab, and patch out the hard-coded script path (using `subtituteInPlace`)? It is available in `src/deb/filius.desktop`.
