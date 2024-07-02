From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh-password: add tests for ssh login with password
Date: Tue, 02 Jul 2024 22:42:56 +0000
Message-ID: <318997.rc1663245448@nixpkgs.nixlore.dev>
In-Reply-To: <318997.patch.0be1fb277ab2@nixpkgs.nixlore.dev>
References: <318997@nixpkgs.nixlore.dev> <318997.patch.0be1fb277ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318997#discussion_r1663245448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh-password.nix b/nixos/tests/openssh-password.nix
> @@ -0,0 +1,117 @@
> [...]
> +          PermitEmptyPasswords = "yes";
> +          PasswordAuthentication = true;
> +        };
> +      };
> +      security.pam.services.sshd.allowNullPassword = true;
> +      users.groups = { alice = { }; };
> +      users.users = {
> +        # root.hashedPasswordFile = "${pkgs.writeText "hashed-password.root" ""}";

```suggestion
```
