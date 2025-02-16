From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdx-language-server: init at 0.5.2
Date: Sun, 16 Feb 2025 20:44:06 +0000
Message-ID: <382210.rc1957410350@nixpkgs.nixlore.dev>
In-Reply-To: <382210.patch.c71c353f8f61@nixpkgs.nixlore.dev>
References: <382210@nixpkgs.nixlore.dev> <382210.patch.c71c353f8f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382210#discussion_r1957410350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdx-language-server/package.nix b/pkgs/by-name/md/mdx-language-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  npmDepsHash = "sha256-IONV1wxETazDaXzYfqiYrM+A8c36VcnlzTj3lmxA9ug=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "A language server for MDX.";

```suggestion
    description = "Language server for MDX";
```
