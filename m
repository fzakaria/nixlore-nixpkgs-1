From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: Fix build for macOS
Date: Tue, 03 Sep 2024 09:54:09 +0000
Message-ID: <339218.rc1741774826@nixpkgs.nixlore.dev>
In-Reply-To: <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
References: <339218@nixpkgs.nixlore.dev> <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339218#discussion_r1741774826
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,30 +1,35 @@
> [...]
>    pname = "sqlitebrowser";
>    version = "3.13.0";
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "v${version}";
> +    owner = finalAttrs.pname;

```suggestion
    owner = "sqlitebrowser";
```

https://github.com/NixOS/nixpkgs/issues/277994
