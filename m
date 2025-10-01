From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Wed, 01 Oct 2025 11:55:59 +0000
Message-ID: <377643.rc2394318204@nixpkgs.nixlore.dev>
In-Reply-To: <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2394318204
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    mainProgram = "lmms";
> +    homepage = "https://lmms.io";
> +    license = licenses.gpl2Plus;
> +    platforms = [
> +      "x86_64-linux"
> +    ];
> +    maintainers = with maintainers; [ wizardlink ];
> +  };

```suggestion
  meta = {
    description = "DAW similar to FL Studio (music production software)";
    mainProgram = "lmms";
    homepage = "https://lmms.io";
    license = lib.licenses.gpl2Plus;
    platforms = [
      "x86_64-linux"
    ];
    maintainers = with lib.maintainers; [ wizardlink ];
  };
```
