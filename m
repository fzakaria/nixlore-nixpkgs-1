From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Tue, 19 Nov 2024 06:22:40 +0000
Message-ID: <265771.rc1847706846@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1847706846
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,168 @@
> [...]
> -    maintainers = with lib.maintainers; [ aleksana ];
> -    platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "Dorion";
> +    maintainers = with lib.maintainers; [
> +      nyabinary
> +      aleksana
> +      griffi-gh

```suggestion
      griffi-gh
      getchoo
```
Feel free to add me as well. I like this as an edge case for cargo-tauri.hook
