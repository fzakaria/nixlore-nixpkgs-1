From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mybbscan: init at 3.2.0
Date: Sun, 07 Jul 2024 08:51:02 +0000
Message-ID: <325187.rc1667641704@nixpkgs.nixlore.dev>
In-Reply-To: <325187.patch.def4dee7a5c4@nixpkgs.nixlore.dev>
References: <325187@nixpkgs.nixlore.dev> <325187.patch.def4dee7a5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325187#discussion_r1667641704
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/mybbscan/scan.py" \
> +      --add-flags "$out/share/mybbscan/scan.py"
> +  '';
> +
> +  meta = {
> +    description = "Scans plugins directory for possible vulnerable plugins";
> +    homepage = "https://github.com/0xB9/MyBBscan";
> +    license = lib.licenses.unfree;

```suggestion
    # https://github.com/0xB9/MyBBscan/issues/12
    license = lib.licenses.unfree;
```
