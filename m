From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.1 -> 1.10.1-unstable-2024-04-02
Date: Wed, 03 Apr 2024 07:34:25 +0000
Message-ID: <301154.rc1549089861@nixpkgs.nixlore.dev>
In-Reply-To: <301154.patch.b213b627a9c9@nixpkgs.nixlore.dev>
References: <301154@nixpkgs.nixlore.dev> <301154.patch.b213b627a9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301154#discussion_r1549089861
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -1,17 +1,19 @@
> [...]
>  , nix
>  , ronn
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "vulnix";
> -  version = "1.10.1";
> +  version = "unstable-2024-04-02";

```suggestion
  version = "1.10.1-unstable-2024-04-02";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
