From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qidi-slicer-bin: init at 1.2.0
Date: Sun, 25 Aug 2024 12:54:31 +0000
Message-ID: <337224.rc1730330812@nixpkgs.nixlore.dev>
In-Reply-To: <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
References: <337224@nixpkgs.nixlore.dev> <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337224#discussion_r1730330812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      QIDISlicer is a 3D printer slicing software that works with all QIDI Technology printers and filaments.
> +      It is easy to use and has all the functions you need to learn 3D printing.'';
> +    homepage = "https://github.com/QIDITECH/QIDISlicer";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ j0hax ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "qidi-slicer";

```suggestion
    mainProgram = "qidi-slicer";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNative ];
```
