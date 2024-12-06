From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: 0-unstable-2024-06-07 -> 3.0.5
Date: Fri, 06 Dec 2024 14:38:25 +0000
Message-ID: <362130.rc1873441958@nixpkgs.nixlore.dev>
In-Reply-To: <362130.patch.ddf76258622b@nixpkgs.nixlore.dev>
References: <362130@nixpkgs.nixlore.dev> <362130.patch.ddf76258622b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362130#discussion_r1873441958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dra-cla/package.nix b/pkgs/by-name/dr/dra-cla/package.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "3.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "CoolnsX";
>      repo = "dra-cla";
> -    rev = "24d7eaa5d433bc2cbbba4f23552cd812506fefee";
> -    hash = "sha256-BmBQSkLSq+BaxkzXEy3hlI3qNq2NCIoGKDKt7gyDz+s=";
> +    rev = "68e9868354bd9fefa72dbe1e7991bc1f6d184aa2";

```suggestion
    # upstream is not tagging releases
    rev = "68e9868354bd9fefa72dbe1e7991bc1f6d184aa2";
```
