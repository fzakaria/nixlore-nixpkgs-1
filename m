From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csv-tui: init at 1.1
Date: Sat, 17 Aug 2024 15:07:53 +0000
Message-ID: <334839.rc1720789792@nixpkgs.nixlore.dev>
In-Reply-To: <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
References: <334839@nixpkgs.nixlore.dev> <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334839#discussion_r1720789792
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csv-tui/package.nix b/pkgs/by-name/cs/csv-tui/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-IRXLwZ2FHcCDmDVJ0xnV/4q+X2AFXPX/+Ph4Xxo3DyM=";
> +  };
> +
> +  cargoHash = "sha256-wgeVcX0zSXffAuvKw2eKXC846WlC8F9UGMoxP3IXoLE=";
> +
> +  meta = with lib; {
> +    description = "A terminal based csv editor which is designed to be not a ram hog like standard csv editors, but more useful than other text editors";

```suggestion
    description = "Terminal based csv editor designed to be not a ram hog like standard csv editors, but more useful than other text editors";
```
Refer to the `meta.description` rules here: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
