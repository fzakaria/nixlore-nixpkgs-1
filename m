From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: init at 3.5.0.0
Date: Mon, 25 Mar 2024 20:56:32 +0000
Message-ID: <287104.rc1538230353@nixpkgs.nixlore.dev>
In-Reply-To: <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
References: <287104@nixpkgs.nixlore.dev> <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287104#discussion_r1538230353
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biglybt/package.nix b/pkgs/by-name/bi/biglybt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru.updateScript.command = [ ./update.sh ];
> +
> +  meta = with lib; {
> +    description = "Feature-filled Bittorrent client based on the Azureus";
> +    homepage = "https://www.biglybt.com/";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
```
