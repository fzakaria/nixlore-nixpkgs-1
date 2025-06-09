From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] style50: init at 2.10.4
Date: Mon, 09 Jun 2025 13:24:20 +0000
Message-ID: <412428.rc2135717724@nixpkgs.nixlore.dev>
In-Reply-To: <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev> <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428#discussion_r2135717724
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    autopep8
> +    icdiff
> +    jinja2
> +    jsbeautifier
> +    libclang

```suggestion
```
