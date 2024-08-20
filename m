From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Tue, 20 Aug 2024 08:38:50 +0000
Message-ID: <335987.rc1722922755@nixpkgs.nixlore.dev>
In-Reply-To: <335987@nixpkgs.nixlore.dev>
References: <335987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335987#discussion_r1722922755
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
> @@ -55,6 +55,8 @@ let
>            msal-extensions
>            msal
>            msrestazure
> +          oras
> +          oschmod

```suggestion
```
This shouldn't be needed. Otherwise looks good.
