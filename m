From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dam: init at 0-unstable-2025-04-20
Date: Fri, 08 Aug 2025 22:27:22 +0000
Message-ID: <421263.rc2264079379@nixpkgs.nixlore.dev>
In-Reply-To: <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
References: <421263@nixpkgs.nixlore.dev> <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421263#discussion_r2264079379
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "dam";
> +  version = "0-unstable-2025-04-20";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "sewn";
> +    repo = "dam";
> +    rev = "ed8e349067";

```suggestion
    rev = "ed8e349067";
```
use full hash
