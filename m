From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deutex: init at 5.2.3
Date: Thu, 22 May 2025 15:10:48 +0000
Message-ID: <409483.rc2102808830@nixpkgs.nixlore.dev>
In-Reply-To: <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
References: <409483@nixpkgs.nixlore.dev> <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409483#discussion_r2102808830
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInput = [
> +    libpng
> +  ];
> +
> +  meta = {
> +    description = "Command-line tool to reate and modify WAD files for games built on the original Doom engine";

```suggestion
    description = "Command-line tool to create and modify WAD files for games built on the original Doom engine";
```
