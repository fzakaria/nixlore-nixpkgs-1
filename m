From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: init at 0.4.3
Date: Fri, 03 Jan 2025 07:32:17 +0000
Message-ID: <369358.rc1901530384@nixpkgs.nixlore.dev>
In-Reply-To: <369358.patch.3c321b3f03f3@nixpkgs.nixlore.dev>
References: <369358@nixpkgs.nixlore.dev> <369358.patch.3c321b3f03f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369358#discussion_r1901530384
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorHash = "sha256-nDE3GUZl5OBSlhRpJBixUbWhhFMeieidNrSIzOOB/9g=";
> +
> +  buildInputs = [
> +    udev
> +  ];
> +
> +  meta = {

```suggestion
  ];

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
