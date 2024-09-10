From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] see-cat: init at 0.8.1
Date: Tue, 10 Sep 2024 07:31:55 +0000
Message-ID: <340941.rc1751416243@nixpkgs.nixlore.dev>
In-Reply-To: <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
References: <340941@nixpkgs.nixlore.dev> <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340941#discussion_r1751416243
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = {
> +    description = "Cute cat(1) for the terminal with advanced code viewing, Markdown rendering, 🌳 tree-sitter syntax highlighting, and more.";

```suggestion
    description = "Cute cat(1) for the terminal";
```
