From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toot: 0.41.1 -> 0.42.0
Date: Sun, 10 Mar 2024 09:34:15 +0000
Message-ID: <294675.rc1518803503@nixpkgs.nixlore.dev>
In-Reply-To: <294675.patch.e7695eec30df@nixpkgs.nixlore.dev>
References: <294675@nixpkgs.nixlore.dev> <294675.patch.e7695eec30df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294675#discussion_r1518803503
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.42.0";
>  
>    src = fetchFromGitHub {
>      owner  = "ihabunek";
>      repo   = "toot";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-FwxA8YJzNKEK5WjdDi8PIufHh+SRVMRiFVIQs1iZ0UY=";
> +    sha256 = "sha256-FxA/loJzb/DBI1vWC71IFqdFcwjwIezhBJCGNeBzRoU=";

```suggestion
    hash = "sha256-FxA/loJzb/DBI1vWC71IFqdFcwjwIezhBJCGNeBzRoU=";
```
