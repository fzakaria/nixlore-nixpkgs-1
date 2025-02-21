From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] world-wall-clock: init at 0.1.4
Date: Fri, 21 Feb 2025 17:15:23 +0000
Message-ID: <306171.rc1965901396@nixpkgs.nixlore.dev>
In-Reply-To: <306171.patch.571a990083b8@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev> <306171.patch.571a990083b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171#discussion_r1965901396
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "world-wall-clock";
> +  version = "0.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ddelabru";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
This is now the preferred argument when fetching a tag. `rev` should only be used for specific commits.
