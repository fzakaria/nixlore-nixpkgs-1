From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Tue, 20 Feb 2024 21:19:12 +0000
Message-ID: <289999.rc1496525796@nixpkgs.nixlore.dev>
In-Reply-To: <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1496525796
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,234 @@
> [...]
> +        version = "4.6.2-22220919";
> +        url = "${baseUrl}/8a93ce23-4f88-4ae8-b067-ae174291e98f/c609234d-59f2-4758-a113-0ec5bbe4b120/${name}";
> +        hash = "sha256-3B1cUDldoTqLsbSARj2abM65nv+Ot0z/Fa35/klJXEY=";
> +        binName = "ovftool.bin";
> +      };
> +      "x86_64-darwin" = rec {
> +        name = "VMware-ovftool-${version}-mac.x64.zip";
> +        version = "4.6.0-21452615";

Looks like there is a 4.6.2 build?

https://developer.vmware.com/web/tool/ovf-tool/
