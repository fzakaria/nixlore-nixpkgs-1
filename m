From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 26 Nov 2024 17:25:29 +0000
Message-ID: <356831.rc1858960894@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1858960894
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/matlab.nix b/pkgs/applications/science/math/matlab/matlab.nix
> @@ -0,0 +1,161 @@
> [...]
> +    '';
> +
> +    dontFixup = true;
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +    name = "matlab";
> +    exec = "matlab -desktop -useStartupFolderPref";

```suggestion
    exec = "matlab -desktop -useStartupFolderPref %F";
```
