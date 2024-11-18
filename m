From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Mon, 18 Nov 2024 13:08:46 +0000
Message-ID: <340706.rc1846555898@nixpkgs.nixlore.dev>
In-Reply-To: <340706.patch.4e17c3e53fda@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.patch.4e17c3e53fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1846555898
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  passthru = {
> +    web = callPackage ./web.nix { };
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/owncloud/web";
> +    description = "Next generation frontend for ownCloud Infinite Scale ";

```suggestion
    description = "Next generation frontend for ownCloud Infinite Scale";
```
