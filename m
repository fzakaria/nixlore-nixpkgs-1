From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mediagoblin: init at 0.14.0, nixos/mediagoblin: init
Date: Thu, 31 Oct 2024 09:24:39 +0000
Message-ID: <350578.rc1824136701@nixpkgs.nixlore.dev>
In-Reply-To: <350578.patch.3442e32b1be9@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev> <350578.patch.3442e32b1be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578#discussion_r1824136701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  pythonImportsCheck = [ "mediagoblin" ];
> +
> +  passthru = {
> +    inherit python;
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
