From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Sat, 22 Mar 2025 22:28:41 +0000
Message-ID: <388272.rc2008959169@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r2008959169
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -4,40 +4,69 @@
> [...]
> -  version = "0.41.0";
> +  version = "0.50.0";
>  
>    src = fetchFromGitHub {
> -    owner = "defenseunicorns";
> +    owner = "zarf-dev";
>      repo = "zarf";
>      rev = "v${version}";

```suggestion
    tag = "v${version}"; # also update ldflags
```
This guarantees a tag is fetched, not a branch
