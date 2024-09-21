From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 21 Sep 2024 01:30:45 +0000
Message-ID: <340557.rc1769387417@nixpkgs.nixlore.dev>
In-Reply-To: <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev> <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#discussion_r1769387417
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autologin/package.nix b/pkgs/by-name/au/autologin/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "Run a command inside of a new PAM user session";
> +    homepage = "https://sr.ht/~kennylevinsen/autologin";
> +    changelog = "https://git.sr.ht/~kennylevinsen/autologin/refs/${version}";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ beviu ];
> +    mainProgram = "autologin";

```suggestion
  meta = {
    description = "Run a command inside of a new PAM user session";
    homepage = "https://sr.ht/~kennylevinsen/autologin";
    changelog = "https://git.sr.ht/~kennylevinsen/autologin/refs/${version}";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ beviu ];
    mainProgram = "autologin";
```
