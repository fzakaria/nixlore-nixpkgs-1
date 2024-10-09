From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Wed, 09 Oct 2024 20:21:59 +0000
Message-ID: <346397.rc1794177952@nixpkgs.nixlore.dev>
In-Reply-To: <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1794177952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo15/package.nix b/pkgs/by-name/od/odoo15/package.nix
> @@ -1,13 +1,20 @@
> [...]
> +, fetchFromGitHub
> +, fetchzip
> +, python310
> +, rtlcss
> +, wkhtmltopdf
> +, nixosTests
> +, odoo_version ? "15.0"
> +, odoo_release ? "20240924"

```suggestion
```
same as below
