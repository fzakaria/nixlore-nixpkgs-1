From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Tue, 18 Jun 2024 01:30:29 +0000
Message-ID: <320649.rc1643608827@nixpkgs.nixlore.dev>
In-Reply-To: <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1643608827
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3836,6 +3836,23 @@ let
> [...]
> +          name = "night-owl";
> +          publisher = "sdras";
> +          version = "2.0.1";
> +          hash = "sha256-AqfcVV9GYZ+GLgusXfij9z4WzrU9cCHp3sdZb0i6HzE=";
> +        };
> +        meta = {
> +          changelog = "https://github.com/sdras/night-owl-vscode-theme/releases";
> +          description = "A VS Code theme for the night owls out there. Now introducing Light Owl theme for daytime usage. Decisions were based on meaningful contrast for reading comprehension and for optimal razzle dazzle.";

Description has to be shorter. (make it the shortest you can)
