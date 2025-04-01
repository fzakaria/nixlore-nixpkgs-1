From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build(deps): bump cachix/install-nix-action from {30,31} to 31.1.0
Date: Tue, 01 Apr 2025 19:41:47 +0000
Message-ID: <394893.rc2023577540@nixpkgs.nixlore.dev>
In-Reply-To: <394893.patch.20b0605f58cc@nixpkgs.nixlore.dev>
References: <394893@nixpkgs.nixlore.dev> <394893.patch.20b0605f58cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394893#discussion_r2023577540
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -27,7 +27,7 @@ jobs:
>            rev=$(jq -r .rev ci/pinned-nixpkgs.json)
>            echo "url=https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" >> "$GITHUB_ENV"
>  
> -      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
> +      - uses: cachix/install-nix-action@d1ca217b388ee87b2507a9a93bf01368bde7cec2 # v31.1.0

```suggestion
      - uses: cachix/install-nix-action@d1ca217b388ee87b2507a9a93bf01368bde7cec2 # v31
```
