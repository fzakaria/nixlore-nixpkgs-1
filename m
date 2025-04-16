From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add update script; 8.2.100 -> 8.4.0
Date: Wed, 16 Apr 2025 06:44:40 +0000
Message-ID: <398957.rc2046197646@nixpkgs.nixlore.dev>
In-Reply-To: <398957.patch.5338f03232fc@nixpkgs.nixlore.dev>
References: <398957@nixpkgs.nixlore.dev> <398957.patch.5338f03232fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398957#discussion_r2046197646
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -17,6 +17,7 @@
>    libuchardet,
>    libusb1,
>    libwebp,
> +  nix-update-script,

```suggestion
  gitUpdater,
```
