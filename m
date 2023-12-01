From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 03:41:00 +0000
Message-ID: <271347.rc1411566047@nixpkgs.nixlore.dev>
In-Reply-To: <271347.patch.faf5bc67d7a0@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev> <271347.patch.faf5bc67d7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#discussion_r1411566047
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowmachine/package.nix b/pkgs/by-name/sn/snowmachine/package.nix
> @@ -1,16 +1,16 @@
> [...]
>      inherit pname version;
> -    sha256 = "1v385hhxy2a8vx5p0fhn0di8l4qfpb0a86j6nwsg0aw6ngb09qf1";
> +    hash = "sha256:119e6da12f430af1519f1a9f091b77b7676c7a9dbeaab6616cb196fe793d8e61";
>    };
>  
> -  buildInputs = [ setuptools-git ];
> -  propagatedBuildInputs = [ click colorama ];
> +  propagatedBuildInputs = [ click colorama hatchling ];

```suggestion
  propagatedBuildInputs = with python3Packages;  [ click colorama hatchling ];
```
