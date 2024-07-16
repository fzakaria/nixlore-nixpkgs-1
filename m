From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Tue, 16 Jul 2024 11:43:13 +0000
Message-ID: <326334.rc1679244730@nixpkgs.nixlore.dev>
In-Reply-To: <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev> <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#discussion_r1679244730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  executables = ["kryptor"];
> +
> +  dotnetFlags = ["-p:IncludeNativeLibrariesForSelfExtract=true"];
> +
> +  meta = {
> +    changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
> +    description = "A simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";

```suggestion
    description = "Simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";
```
