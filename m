From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Mon, 24 Mar 2025 18:11:17 +0000
Message-ID: <374527.rc2010700222@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2010700222
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  # To correlate scipVersion and version, check: https://scipopt.org/#news
> +  scipVersion = "9.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "scipopt";
> +    repo = "zimpl";
> +    rev = "v362";

```suggestion
    tag = "v${version}";
```
