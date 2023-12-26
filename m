From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings-daemon: init at unstable-2023-12-29
Date: Tue, 26 Dec 2023 22:27:29 +0000
Message-ID: <266360.rc1436632565@nixpkgs.nixlore.dev>
In-Reply-To: <266360.patch.ae167ef5c580@nixpkgs.nixlore.dev>
References: <266360@nixpkgs.nixlore.dev> <266360.patch.ae167ef5c580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266360#discussion_r1436632565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkg-config
> +, udev
> +

```suggestion
```
