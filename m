From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sun, 11 Aug 2024 15:40:43 +0000
Message-ID: <332816.rc1713010333@nixpkgs.nixlore.dev>
In-Reply-To: <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1713010333
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-X github.com/bitrise-io/bitrise/version.BuildNumber=0"
> +  ];
> +  CGO_ENABLED = 0;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/bitrise-io/bitrise/releases/tag/${src.rev}";

@Pandapip1 is there anything solved about parametric changelogs?
