From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-manager: init at 1.1.4
Date: Tue, 03 Mar 2026 11:45:36 +0000
Message-ID: <425497.rc2877796727@nixpkgs.nixlore.dev>
In-Reply-To: <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
References: <425497@nixpkgs.nixlore.dev> <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425497#discussion_r2877796727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +        tag = "v0.3.977";
> +        hash = "sha256-KABEveISMy31B4kXoYY5IwFouoI4L9Jco5qMcnpeL2s=";
> +      };
> +
> +      vendorHash = "sha256-pVZjZCXT/xhBCMyZdR7kEmB9jqhTwRISFp63bQf6w5A=";
> +
> +      subPackages = [ "cmd/templ" ];
> +    })

Would it make sense to package this properly as `pkgs.templ`?
If not, I would still have it in a `let in` block.
