From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bt-migrate: init at 0-unstable-2023-08-17
Date: Wed, 06 Mar 2024 20:22:56 +0000
Message-ID: <293588.rc1515110699@nixpkgs.nixlore.dev>
In-Reply-To: <293588.patch.771fc3eea5ef@nixpkgs.nixlore.dev>
References: <293588@nixpkgs.nixlore.dev> <293588.patch.771fc3eea5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293588#discussion_r1515110699
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bt-migrate/package.nix b/pkgs/by-name/bt/bt-migrate/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp BtMigrate $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Torrent state migration tool";
> +    homepage = "https://github.com/mikedld/bt-migrate?tab=readme-ov-file";

```suggestion
    homepage = "https://github.com/mikedld/bt-migrate";
```

query parameter does nothing as far as i can tell
