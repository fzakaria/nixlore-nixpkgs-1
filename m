From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 22 Feb 2024 09:42:28 +0000
Message-ID: <290526.rc1498953941@nixpkgs.nixlore.dev>
In-Reply-To: <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1498953941
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    xorg.libXft
> +    xorg.libXinerama
> +    xorg.xsetroot
> +  ];
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  preBuild = "cd chadwm";
> +
> +    meta = with lib; {

```suggestion
  meta = with lib; {
```
