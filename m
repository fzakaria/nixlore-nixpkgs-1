From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Fri, 23 May 2025 09:06:34 +0000
Message-ID: <408988.rc2104164904@nixpkgs.nixlore.dev>
In-Reply-To: <408988.patch.2a5130e87d3b@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev> <408988.patch.2a5130e87d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#discussion_r2104164904
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litra-autotoggle/package.nix b/pkgs/by-name/li/litra-autotoggle/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp *.rules $out/etc/udev/rules.d
> +  '';
> +
> +  meta = {
> +    description = "Automatically turn your Logitech Litra device on when your webcam turns on, and off when your webcam turns off";

```suggestion
    description = "Automatically sync your Logitech Litra light with your webcam";
```
(Too long)
