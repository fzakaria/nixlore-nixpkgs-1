From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xlink: init at 0-unstable-2025-14-03
Date: Sun, 23 Mar 2025 12:02:42 +0000
Message-ID: <392352.rc2009094337@nixpkgs.nixlore.dev>
In-Reply-To: <392352.patch.630f16b360ec@nixpkgs.nixlore.dev>
References: <392352@nixpkgs.nixlore.dev> <392352.patch.630f16b360ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392352#discussion_r2009094337
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xlink/package.nix b/pkgs/by-name/xl/xlink/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  libusb1,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "xlink";
> +  version = "0.0.0-unstable-2025-14-03";

```suggestion
  version = "0-unstable-2025-14-03";
```

Usual convention is to use one `0`, inplace of the version if upstream provides no such tags.
