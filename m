From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: init at 1.0.0
Date: Sun, 23 Jun 2024 14:49:54 +0000
Message-ID: <321219.rc1650091883@nixpkgs.nixlore.dev>
In-Reply-To: <321219.patch.dbc9dcd31183@nixpkgs.nixlore.dev>
References: <321219@nixpkgs.nixlore.dev> <321219.patch.dbc9dcd31183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321219#discussion_r1650091883
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "macOS Window management made elegant";
> +    homepage = "https://github.com/MrKai77/Loop";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ matteopacini ];
> +    platforms = platforms.darwin;

Adding `meta.sourceProvenance` would be helpful.
```suggestion
    platforms = platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
