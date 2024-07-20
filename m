From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unhide-gui: init at 20220611
Date: Sat, 20 Jul 2024 18:40:44 +0000
Message-ID: <328578.rc1685517217@nixpkgs.nixlore.dev>
In-Reply-To: <328578.patch.c9ea1b965605@nixpkgs.nixlore.dev>
References: <328578@nixpkgs.nixlore.dev> <328578.patch.c9ea1b965605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328578#discussion_r1685517217
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --add-flags "$out/share/unhideGui/unhideGui.py"
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = {
> +    description = "Stable version of Unhide";

```suggestion
    description = "Forensic tool to find hidden processes and TCP/UDP ports by rootkits, LKMs or other hiding technique";
```
