From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] omenrgb: init at rebase-16.5
Date: Fri, 08 Aug 2025 19:11:25 +0000
Message-ID: <423745.rc2263814811@nixpkgs.nixlore.dev>
In-Reply-To: <423745.patch.4b5146dd8a0f@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev> <423745.patch.4b5146dd8a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745#discussion_r2263814811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omenrgb/package.nix b/pkgs/by-name/om/omenrgb/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GUI for controlling RGB lighting on OMEN laptops for Linux";
> +    homepage = "https://github.com/lemogne/omenrgb";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ern775 ];
> +    mainProgram = "omenrgb";
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "GUI for controlling RGB lighting on OMEN laptops for Linux";
    homepage = "https://github.com/lemogne/omenrgb";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ern775 ];
    mainProgram = "omenrgb";
    platforms = lib.platforms.all;
```
with lib is out date
