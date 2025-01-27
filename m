From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Mon, 27 Jan 2025 14:04:54 +0000
Message-ID: <294622.rc1930583258@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1930583258
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +        "Science"
> +        "Astronomy"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "XEphem is an interactive astronomy program for all UNIX platforms.";

```suggestion
    description = "Interactive astronomy program for all UNIX platforms";
```
Description should not repeat the package name or end with a period.
