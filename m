From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:23:13 +0000
Message-ID: <326368.rc1700996748@nixpkgs.nixlore.dev>
In-Reply-To: <326368.patch.c8510e5cf20b@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.patch.c8510e5cf20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1700996748
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -97,8 +97,8 @@ buildPythonApplication rec {
>      description = "QR code scanner desktop app for Linux";
>      homepage = "https://github.com/hongquan/CoBang";
>      license = licenses.gpl3Only;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ dvaerum aleksana ];

```suggestion
    maintainers = with maintainers; [ dvaerum aleksana ];
```
I'd default to alphabetical order. While the list may be small now, it could grow in the future.
