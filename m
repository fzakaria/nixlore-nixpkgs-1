From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 2022-09-30 -> 2024-03-17
Date: Sat, 16 Mar 2024 05:20:35 +0000
Message-ID: <296255.rc1527097719@nixpkgs.nixlore.dev>
In-Reply-To: <296255.patch.88e6f980d99e@nixpkgs.nixlore.dev>
References: <296255@nixpkgs.nixlore.dev> <296255.patch.88e6f980d99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296255#discussion_r1527097719
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fzf-git-sh/default.nix b/pkgs/shells/fzf-git-sh/default.nix
> @@ -17,13 +17,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fzf-git-sh";
> -  version = "unstable-2022-09-30";
> +  version = "unstable-2024-02-17";

```suggestion
  version = "0-unstable-2024-02-17";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
