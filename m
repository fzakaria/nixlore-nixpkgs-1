From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 17:56:42 +0000
Message-ID: <384857.rc1977941333@nixpkgs.nixlore.dev>
In-Reply-To: <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1977941333
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +        and `nixfmt` with your editors format-on-save feature.
> +
> +      - To check formatting in CI, run the following in a checkout of your Git repository:
> +        ```
> +        treefmt --ci
> +        ```
> +
> +      For more flexibility, you can customise this package using

Nit: should probably also have a colon?

```suggestion
      For more flexibility, you can customise this package using:
```

---

Also _very_ minor nit: some of your code blocks have a preceding blank line, while others do not. This should probably be consistent.
