From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Wed, 21 May 2025 17:54:10 +0000
Message-ID: <409224.rc2100868201@nixpkgs.nixlore.dev>
In-Reply-To: <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev> <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#discussion_r2100868201
X-GitHub-Login: Sigmanificient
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
> +    description = "Base91 CLI tool written in C";

```suggestion
    description = "CLI tool for encoding binary data as ASCII characters";
```
We want to a description that give more information about what the project does
