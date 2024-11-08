From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: 12.2.4 -> 17.37.1, migrate to buildNpmPackage
Date: Fri, 08 Nov 2024 10:27:32 +0000
Message-ID: <350891.rc1834098857@nixpkgs.nixlore.dev>
In-Reply-To: <350891.patch.4c0227b02a65@nixpkgs.nixlore.dev>
References: <350891@nixpkgs.nixlore.dev> <350891.patch.4c0227b02a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350891#discussion_r1834098857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
> @@ -1,18 +1,39 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Netlify command line tool";
> +    homepage = "https://github.com/netlify/cli";
> +    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ winter ];

Thats not you, or is it?
