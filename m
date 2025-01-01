From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: init at 79
Date: Wed, 01 Jan 2025 15:01:22 +0000
Message-ID: <366003.rc1900414205@nixpkgs.nixlore.dev>
In-Reply-To: <366003.patch.bcbe34f62862@nixpkgs.nixlore.dev>
References: <366003@nixpkgs.nixlore.dev> <366003.patch.bcbe34f62862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366003#discussion_r1900414205
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm444 "$cmakeDir"/pigpio.py "$out/${python3.sitePackages}"/pigpio.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "A C library for the Raspberry which allows control of the General Purpose Input Outputs (GPIO)";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "Raspberry library to control the General Purpose Input Outputs (GPIO)";
```
