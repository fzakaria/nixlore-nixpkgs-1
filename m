From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edgedb: 3.4.0 -> 4.0.2
Date: Thu, 28 Dec 2023 00:52:22 +0000
Message-ID: <277193.rc1437309643@nixpkgs.nixlore.dev>
In-Reply-To: <277193.patch.ebb198fb483e@nixpkgs.nixlore.dev>
References: <277193@nixpkgs.nixlore.dev> <277193.patch.ebb198fb483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277193#discussion_r1437309643
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -19,21 +19,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "edgedb";
>      repo = "edgedb-cli";
> -    rev =  "v${version}";
> -    sha256 = "sha256-w6YpjSmh517yat45l4gGdV6qWD4O3aCx/6LL5wea+RA=";
> +    rev = "v${version}";
> +    sha256 = "sha256-uilotat61U6jW1NLh7fVHOujkzUSFRdpeOx+ECGsByY=";

```suggestion
    hash = "sha256-uilotat61U6jW1NLh7fVHOujkzUSFRdpeOx+ECGsByY=";
```
