From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengv: init at 0-unstable-2020-08-06
Date: Fri, 08 Mar 2024 20:29:10 +0000
Message-ID: <293265.rc1518260907@nixpkgs.nixlore.dev>
In-Reply-To: <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
References: <293265@nixpkgs.nixlore.dev> <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293265#discussion_r1518260907
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengv/package.nix b/pkgs/by-name/op/opengv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  cmakeFlakes = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  meta = with lib; {
> +    description = "OpenGV is a collection of computer vision methods for solving geometric vision problems.";

```suggestion
    description = "A collection of computer vision methods for solving geometric vision problems";
```

description should not start with the package's name or end with a period
