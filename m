From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sispmctl: init at 4.11
Date: Sun, 11 Feb 2024 17:14:49 +0000
Message-ID: <288029.rc1485631364@nixpkgs.nixlore.dev>
In-Reply-To: <288029.patch.57da038a87c2@nixpkgs.nixlore.dev>
References: <288029@nixpkgs.nixlore.dev> <288029.patch.57da038a87c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288029#discussion_r1485631364
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sispmctl/package.nix b/pkgs/by-name/si/sispmctl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    libusb-compat-0_1
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://sispmctl.sourceforge.net/";
> +    description = "USB controlled powerstrips management software";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
See https://sourceforge.net/p/sispmctl/git/ci/master/tree/src/main.c
