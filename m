From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: init at 2024.9.2
Date: Wed, 25 Jun 2025 12:49:48 +0000
Message-ID: <419513.rc2166639317@nixpkgs.nixlore.dev>
In-Reply-To: <419513.patch.d5753cb42e90@nixpkgs.nixlore.dev>
References: <419513@nixpkgs.nixlore.dev> <419513.patch.d5753cb42e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419513#discussion_r2166639317
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    longDescription = ''
> +      The Corteza low-code platform lets you build and iterate CRM, business
> +      process and other structured data apps fast, create intelligent business
> +      process workflows and connect with almost any data source.
> +    '';
> +    homepage = "https://cortezaproject.org/";
> +    downloadPage = "https://github.com/cortezaproject/corteza/releases";
> +    changelog = "https://docs.cortezaproject.org/corteza-docs/2024.9/changelog/index.html";

```suggestion
    changelog = "https://docs.cortezaproject.org/corteza-docs/${lib.versions.majorMinor version}/changelog/index.html";
```
