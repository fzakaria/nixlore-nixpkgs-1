From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Sun, 23 Jun 2024 05:50:06 +0000
Message-ID: <317242.rc1649933971@nixpkgs.nixlore.dev>
In-Reply-To: <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1649933971
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +
> +let
> + dummyElectronApp = ./app.js;
> +in
> +buildNpmPackage rec {
> +  pname = "antimatter-dimensions";
> +  version = "unstable-2024-05-11";

```suggestion
  version = "0-unstable-2024-05-11";
```

Since there is no tagged version, we should hardcode 0.
