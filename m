From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Sat, 26 Oct 2024 20:02:13 +0000
Message-ID: <329764.rc1817920986@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1760021254@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1760021254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1817920986
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  mvnHash = "sha256-IKwpTUEE+WHl4WLkxyGvBmHo5tF9dvhkFobIZ8VAtv4=";
> +
> +  mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
> +
> +  nativeBuildInputs = [
> +    coreutils
> +    libarchive

Added a comment indicating `libarchive`'s use.
