From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-password: init at 0.5.6
Date: Fri, 05 Jul 2024 08:55:32 +0000
Message-ID: <324763.rc1666537761@nixpkgs.nixlore.dev>
In-Reply-To: <324763.patch.e3efdcefe3f9@nixpkgs.nixlore.dev>
References: <324763@nixpkgs.nixlore.dev> <324763.patch.e3efdcefe3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324763#discussion_r1666537761
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nova-password/package.nix b/pkgs/by-name/no/nova-password/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-pBew5c+wlXwMLDjgwwdOSUyTxPGpa9AwbhZni8FfTsQ=";
> +  };
> +
> +  # The repo contains vendored dependencies
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "A tool to decrypt the admin password generated for the VM in OpenStack";

```suggestion
    description = "Decrypt the admin password generated for the VM in OpenStack";
```
