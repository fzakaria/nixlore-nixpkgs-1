From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 03 Sep 2024 01:40:39 +0000
Message-ID: <338795.rc1741335430@nixpkgs.nixlore.dev>
In-Reply-To: <338795.patch.07c852011675@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.patch.07c852011675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1741335430
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postprocessd/package.nix b/pkgs/by-name/po/postprocessd/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    libexif
> +    libraw
> +    opencv4
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
