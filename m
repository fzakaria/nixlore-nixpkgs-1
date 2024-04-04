From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 04 Apr 2024 09:19:30 +0000
Message-ID: <284010.rc1551306386@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1551306386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    changelog = "https://github.com/zed-industries/zed/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      GaetanLepage
> +      niklaskorz
> +    ];
> +    mainProgram = "zed";
> +    platforms = platforms.all;

buildRustPackage sets this to unix by default which IMO is probably more correct.

```suggestion
```
