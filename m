From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Thu, 21 Nov 2024 17:22:03 +0000
Message-ID: <357946.rc1852565509@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2452167223@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2452167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1852565509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/default.nix b/pkgs/development/tools/phase/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  # Prevent stripping of binaries as it might break PyInstaller's binary
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    description = "Phase CLI";
> +    longDescription = "Open source platform for fast-moving engineering teams to secure and deploy application secrets — from development to production.";
> +    homepage = "https://phase.dev";
> +    repository = "https://github.com/phasehq/cli";

There is no such meta attribute.
