From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 10 Mar 2025 10:22:25 +0000
Message-ID: <388656.rc1987002828@nixpkgs.nixlore.dev>
In-Reply-To: <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r1987002828
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/systemd/user
> +    install -Dm644 trawld/trawld.service $out/lib/systemd/user/trawld.service
> +  '';
> +
> +  meta = {
> +    description = "Simple Xresources style linux based configuration system that is independent of distro / display backend (Wayland / X11 / etc).";

```suggestion
    description = "Simple Xresources style linux based configuration system that is independent of distro / display backend (Wayland / X11 / etc)";
```
