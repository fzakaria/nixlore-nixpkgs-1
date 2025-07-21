From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwin: init at 0.6.6
Date: Mon, 21 Jul 2025 04:00:42 +0000
Message-ID: <425205.rc2218140195@nixpkgs.nixlore.dev>
In-Reply-To: <425205.patch.0fedde966c92@nixpkgs.nixlore.dev>
References: <425205@nixpkgs.nixlore.dev> <425205.patch.0fedde966c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425205#discussion_r2218140195
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = placeholder "out" + "/bin/xwin";
> +
> +  meta = {
> +    description = "utility for downloading the Microsoft CRT & Windows SDK libraries";

capitalize
```suggestion
    description = "Utility for downloading the Microsoft CRT & Windows SDK libraries";
```
