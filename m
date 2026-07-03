From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-sk: init at 5.0
Date: Fri, 03 Jul 2026 17:38:18 +0000
Message-ID: <371555.rc3521247254@nixpkgs.nixlore.dev>
In-Reply-To: <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
References: <371555@nixpkgs.nixlore.dev> <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371555#discussion_r3521247254
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-sk/package.nix b/pkgs/by-name/ei/eid-sk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +let
> +  pname = "eid-sk";
> +  version = "5.0";
> +
> +  src = fetchzip {
> +    url = "https://eidas.minv.sk/downloadservice/eidklient/linux/eID_klient_x86_64.tar.gz";

This download URL does not reference the version, so it is likely the hash will break eventually. It would be good to use an archived URL instead
