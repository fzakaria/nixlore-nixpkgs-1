From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Fri, 29 Mar 2024 23:48:01 +0000
Message-ID: <299648.rc1544958583@nixpkgs.nixlore.dev>
In-Reply-To: <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1544958583
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ];
> +
> +    meta = with lib; {
> +        description = "Wayland fork of sxhkd";
> +        homepage = "https://github.com/waycrate/swhkd";
> +        license = licenses.bsd2;
> +        maintainers = with maintainers; [ WhenFreedom ];
> +        mainProgram = "swhkd";

```suggestion
```

the package contains two executibles, neither can meaningfully run without the other, therefore neither can be described as the main program.
