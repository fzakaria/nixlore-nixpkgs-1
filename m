From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.8.0 -> 0.9.1
Date: Sat, 16 Dec 2023 21:25:14 +0000
Message-ID: <274823.rc1428930822@nixpkgs.nixlore.dev>
In-Reply-To: <274823.patch.cc6798be1520@nixpkgs.nixlore.dev>
References: <274823@nixpkgs.nixlore.dev> <274823.patch.cc6798be1520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274823#discussion_r1428930822
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/kaidan/default.nix b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
> @@ -18,14 +21,14 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "invent.kde.org";
>      owner = "network";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "070njci5zyzahmz3nqyp660chxnqx1mxp31w17syfllvrw403qmg";
> +    sha256 = "sha256-F5GhN9hAF2e8b0T3peUnLk8CVd+nq4YR8k52x6ZOoLM=";

```suggestion
    hash = "sha256-F5GhN9hAF2e8b0T3peUnLk8CVd+nq4YR8k52x6ZOoLM=";
```
