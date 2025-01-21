From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Tue, 21 Jan 2025 20:48:10 +0000
Message-ID: <370162.rc1924344968@nixpkgs.nixlore.dev>
In-Reply-To: <370162.rc1921072938@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.rc1921072938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1924344968
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "HCP Command-Line Interface";
> +    homepage = "https://github.com/hashicorp/hcp";
> +    changelog = "https://github.com/hashicorp/hcp/raw/v${version}/CHANGELOG.md";

Switched to `https://github.com/hashicorp/hcp/releases/tag/v${version}`. Seems more concise anyway.
