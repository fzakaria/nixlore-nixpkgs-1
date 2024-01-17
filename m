From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Wed, 17 Jan 2024 20:11:29 +0000
Message-ID: <281588.rc1456422616@nixpkgs.nixlore.dev>
In-Reply-To: <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1456422616
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26838,6 +26838,8 @@ with pkgs;
>  
>    system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
>  
> +  unFTP = callPackage ../servers/unftp { };
> +

The package should be placed under the `pkgs/by-name/so/some-package/package.nix` hierarchy. Which would make this unnecessary.

```suggestion
```
