From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spider: init at 2.33.11
Date: Sat, 15 Mar 2025 00:55:38 +0000
Message-ID: <389981.rc1996471711@nixpkgs.nixlore.dev>
In-Reply-To: <389981.patch.37b7f4020075@nixpkgs.nixlore.dev>
References: <389981@nixpkgs.nixlore.dev> <389981.patch.37b7f4020075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389981#discussion_r1996471711
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "A web crawler and scraper for Rust";
> +    homepage = "https://github.com/spider-rs/spider";
> +    changelog = "https://github.com/spider-rs/spider/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/spider-rs/spider/blob/v${finalAttrs.version}/CHANGELOG.md";
```
