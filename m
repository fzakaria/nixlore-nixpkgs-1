From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Wed, 09 Oct 2024 20:13:55 +0000
Message-ID: <346397.rc1794169243@nixpkgs.nixlore.dev>
In-Reply-To: <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1794169243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo16/package.nix b/pkgs/by-name/od/odoo16/package.nix
> @@ -4,34 +4,14 @@
>  , rtlcss
>  , wkhtmltopdf
>  , nixosTests
> +, odoo_version ? "16.0"
> +, odoo_release ? "20240924"

```suggestion
```
I don't think we should have those in inputs. The hashes are not updated so things don't work as expected and we generally have overrides for that.
