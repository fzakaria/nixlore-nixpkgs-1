From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 10 Nov 2024 12:15:52 +0000
Message-ID: <338660.rc1835678020@nixpkgs.nixlore.dev>
In-Reply-To: <338660.rc1827048422@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.rc1827048422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1835678020
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/codd/default.nix b/pkgs/development/tools/database/codd/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  testFlags = [
> +    "--skip"
> +    "/DbDependentSpecs/"
> +    "--skip"
> +    "/SystemResourcesSpecs/"
> +  ];
> +
> +  description = "CLI tool that applies plain postgres SQL migrations atomically with strong and automatic cross-environment schema equality checks";

Oh, I didn't see that. Then it is okay.
