From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Thu, 13 Jun 2024 19:50:27 +0000
Message-ID: <319628.rc1638798103@nixpkgs.nixlore.dev>
In-Reply-To: <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1638798103
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "A shell script to build fancy DMGs";
> +    homepage = "https://github.com/create-dmg/create-dmg";
> +
> +    license = licenses.mit;
> +
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [

```suggestion
    license = lib.licenses.mit;

    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [
```
