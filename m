From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Sun, 09 Feb 2025 22:10:39 +0000
Message-ID: <353386.rc1948251207@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1948251207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ]
> +    ++ httpx.optional-dependencies.brotli
> +    ++ textual.optional-dependencies.syntax;
> +
> +  meta = {
> +    description = "Modern API client that lives in your terminal";
> +    mainProgram = "posting";
> +    homepage = "https://posting.sh/";

```suggestion
    homepage = "https://posting.sh/";
    changelog = "https://github.com/darrenburns/posting/releases/tag/${version}";
```
