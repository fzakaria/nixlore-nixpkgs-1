From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Sun, 13 Oct 2024 12:14:48 +0000
Message-ID: <346285.rc1798294344@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798294344
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      own updated tools anyway.
> +    '';
> +    homepage = "https://github.com/meew0/namida";
> +    changelog = "https://github.com/meew0/namida/commits/namida/";
> +    license = lib.licenses.free;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    maintainers = with lib.maintainers; [ jebriggsy ];
> +    platforms = with lib.platforms; [ "x86_64-linux" ];

Seems to work fine on aarch64 as well.
```suggestion
    platforms = lib.platforms.linux;
```
