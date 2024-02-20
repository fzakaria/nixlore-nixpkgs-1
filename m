From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 04:12:57 +0000
Message-ID: <289701.rc1495222915@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1495206314@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1495206314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1495222915
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/logiops/0_3_3.nix b/pkgs/misc/drivers/logiops/0_3_3.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # https://github.com/PixlOne/logiops/issues/307
> +    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +
> +    meta = with lib; {
> +      description = "Unofficial userspace driver for HID++ Logitech devices";
> +      homepage = "https://github.com/PixlOne/logiops";
> +      license = licenses.gpl3Plus;
> +      maintainers = with maintainers; [ ckie ];

If I'm able to get this and the other PR through, I'll add myself :)
