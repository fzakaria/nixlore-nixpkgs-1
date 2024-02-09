From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinecone: init at 0.11.0-unstable-2023-08-10
Date: Fri, 09 Feb 2024 22:38:34 +0000
Message-ID: <287589.rc1484865777@nixpkgs.nixlore.dev>
In-Reply-To: <287589.patch.7e4138598b8b@nixpkgs.nixlore.dev>
References: <287589@nixpkgs.nixlore.dev> <287589.patch.7e4138598b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287589#discussion_r1484865777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinecone/package.nix b/pkgs/by-name/pi/pinecone/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "pinecone";
> +  version = "0.11.0-unstable-2023-08-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "matrix-org";
> +    repo = "pinecone";
> +    rev = "ea4c33717fd74ef7d6f49490625a0fa10e3f5bbc";
> +    sha256 = "sha256-q4EFWXSkQJ2n+xAWuBxdP7nrtv3eFql9LoavWo10dfs=";

```suggestion
    hash = "sha256-q4EFWXSkQJ2n+xAWuBxdP7nrtv3eFql9LoavWo10dfs=";
```
