From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Tue, 17 Dec 2024 00:26:29 +0000
Message-ID: <358030.rc1887740085@nixpkgs.nixlore.dev>
In-Reply-To: <358030.rc1885218898@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.rc1885218898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1887740085
X-GitHub-Login: redxtech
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

Updated!
