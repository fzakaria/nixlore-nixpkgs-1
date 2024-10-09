From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Wed, 09 Oct 2024 20:12:38 +0000
Message-ID: <346397.rc1794167923@nixpkgs.nixlore.dev>
In-Reply-To: <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.patch.d48355b29c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1794167923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo16/package.nix b/pkgs/by-name/od/odoo16/package.nix
> @@ -42,12 +22,9 @@ in python.pkgs.buildPythonApplication rec {
>    src = fetchzip {
>      url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
>      name = "${pname}-${version}";

```suggestion
    name = "odoo-${version}";
```
