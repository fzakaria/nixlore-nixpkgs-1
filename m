From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Sun, 15 Jun 2025 15:33:35 +0000
Message-ID: <400366.rc2148305608@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2148305608
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "node-core-utils";
> +  version = "5.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nodejs";
> +    repo = "node-core-utils";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
This is the preferred way to fetch tagged releases.
