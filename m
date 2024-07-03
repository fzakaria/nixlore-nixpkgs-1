From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Wed, 03 Jul 2024 20:23:30 +0000
Message-ID: <320806.rc1664739862@nixpkgs.nixlore.dev>
In-Reply-To: <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev> <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r1664739862
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.panic.com/playdate_sdk/Linux/PlaydateSDK-${version}.tar.gz";
> +    sha256 = "d5bee3ee590dd7a60ee04516c993d9f8f3c2f526b7005a0de5cf3802b4c65e89";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    copyDesktopItems

there are no deskopItems defined to be copied
```suggestion

```
