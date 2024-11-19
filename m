From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-timer: init at 1.1.1
Date: Tue, 19 Nov 2024 10:57:57 +0000
Message-ID: <357092.rc1848122282@nixpkgs.nixlore.dev>
In-Reply-To: <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
References: <357092@nixpkgs.nixlore.dev> <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357092#discussion_r1848122282
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +  tags = [
> +    "wayland"
> +  ];
> +
> +  postInstall = ''

```suggestion
  postInstall = ''
    install -Dm644 internal/ui/res/icon.svg $out/share/icons/hicolor/scalable/apps/io.github.efogdev.mpris-timer.svg
```
Icons should be installed as well
