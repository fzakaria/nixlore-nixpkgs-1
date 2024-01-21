From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirit: unstable-2023-12-15 -> 0-unstable-2024-01-11
Date: Sun, 21 Jan 2024 01:26:29 +0000
Message-ID: <282454.rc1460700655@nixpkgs.nixlore.dev>
In-Reply-To: <282454.patch.0996eac93a39@nixpkgs.nixlore.dev>
References: <282454@nixpkgs.nixlore.dev> <282454.patch.0996eac93a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282454#discussion_r1460700655
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirit/package.nix b/pkgs/by-name/sp/spirit/package.nix
> @@ -5,16 +5,16 @@
>  
>  buildGoModule {
>    pname = "spirit";
> -  version = "unstable-2023-12-15";
> +  version = "unstable-2024-01-11";

version requirements have been updated

```
Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or YYYY-MM-DD-Build, a commit authored on March 15, 2022 would have version = "0-unstable-2022-03-15".
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
