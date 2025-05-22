From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Thu, 22 May 2025 03:10:03 +0000
Message-ID: <409224.rc2101534287@nixpkgs.nixlore.dev>
In-Reply-To: <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev> <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#discussion_r2101534287
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-C"
> +    "src"
> +    "install"
> +    "prefix=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "CLI tool for encoding binary data as ASCII characters";

```suggestion
    description = "CLI tool for encoding binary data as ASCII characters";
    homepage = "https://github.com/douzebis/base91";
```
