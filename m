From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: 0.1.7 -> unstable-20231017
Date: Fri, 26 Apr 2024 09:06:26 +0000
Message-ID: <306917.rc1580723192@nixpkgs.nixlore.dev>
In-Reply-To: <306917.patch.5699815edc66@nixpkgs.nixlore.dev>
References: <306917@nixpkgs.nixlore.dev> <306917.patch.5699815edc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306917#discussion_r1580723192
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -5,14 +5,15 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "kb";
> -  version = "0.1.7";
> +  version = "20231017-${lib.strings.substring 0 7 rev}";

```suggestion
  version = "0.1.7-unstable-2023-10-17";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
