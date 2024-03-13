From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: init at 3.5.0.0
Date: Wed, 13 Mar 2024 16:57:25 +0000
Message-ID: <287104.rc1523620989@nixpkgs.nixlore.dev>
In-Reply-To: <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
References: <287104@nixpkgs.nixlore.dev> <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287104#discussion_r1523620989
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biglybt/package.nix b/pkgs/by-name/bi/biglybt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ln -s $out/share/biglybt/biglybt $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript.command = [ ./update.sh ];
> +
> +  meta = with lib; {
> +    description = "Feature-filled Bittorrent client based on the Azureus";

```suggestion
    changelog = "https://github.com/BiglySoftware/BiglyBT/releases/tag/v${version}";
    description = "A BitTorrent client based on the Azureus that supports I2P darknet for privacy";
    downloadPage = "https://github.com/BiglySoftware/BiglyBT";
```
Changelog is first. It's (sort of) alphabetical order.
