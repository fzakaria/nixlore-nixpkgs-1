From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Sat, 14 Dec 2024 18:07:17 +0000
Message-ID: <358030.rc1885218898@nixpkgs.nixlore.dev>
In-Reply-To: <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1885218898
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A full-featured BitTorrent client written in Vue";
> +    homepage = "https://github.com/VueTorrent/VueTorrent";
> +    changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${src.tag}";
```
