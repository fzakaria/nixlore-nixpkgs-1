From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Sat, 30 Nov 2024 18:30:21 +0000
Message-ID: <278142.rc1864427103@nixpkgs.nixlore.dev>
In-Reply-To: <278142.patch.b80606f754b3@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.patch.b80606f754b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1864427103
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlelf/package.nix b/pkgs/by-name/sq/sqlelf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +# ls and cat binaries are referenced in tests
> +, coreutils
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "sqlelf";
> +  version = "0.3";

0.5 was released, and is required for our newer capstone version.
