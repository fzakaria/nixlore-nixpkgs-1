From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphidget22: init at 0-unstable-2024-04-11
Date: Thu, 29 Aug 2024 15:59:05 +0000
Message-ID: <337398.rc1736578535@nixpkgs.nixlore.dev>
In-Reply-To: <337398.patch.7732e956a82f@nixpkgs.nixlore.dev>
References: <337398@nixpkgs.nixlore.dev> <337398.patch.7732e956a82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337398#discussion_r1736578535
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphidget22/package.nix b/pkgs/by-name/li/libphidget22/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    automake
> +    libusb1
> +  ];
> +
> +  meta = with lib; {
> +    description = "libphidget sdk";
> +    homepage = "https://www.phidgets.com/docs/OS_-_Linux";
> +    license = licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Plus;
```
The original request listed more licenses. Is this package only `gpl3Plus`?
