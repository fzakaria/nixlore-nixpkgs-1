From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argon: init at 2.0.21
Date: Fri, 25 Oct 2024 06:33:30 +0000
Message-ID: <351091.rc1816081037@nixpkgs.nixlore.dev>
In-Reply-To: <351091.patch.7e78a8175508@nixpkgs.nixlore.dev>
References: <351091@nixpkgs.nixlore.dev> <351091.patch.7e78a8175508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351091#discussion_r1816081037
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argon/package.nix b/pkgs/by-name/ar/argon/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ];
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  meta = {
> +    description = "Argon - Full featured tool for Roblox development";

```suggestion
    description = "Full featured tool for Roblox development";
```
