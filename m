From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicard-cups-driver: init at 1.4.0
Date: Thu, 05 Sep 2024 14:17:43 +0000
Message-ID: <338852.rc1745635324@nixpkgs.nixlore.dev>
In-Reply-To: <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
References: <338852@nixpkgs.nixlore.dev> <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338852#discussion_r1745635324
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicard-cups-driver/package.nix b/pkgs/by-name/ma/magicard-cups-driver/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +          XR160
> +          XR160. (MB1)
> +          XR260
> +          Ying ING171
> +          Ying ING550
> +    '';
> +    homepage = "https://support.magicard.com/solution/linux-driver/";
> +    license = lib.licenses.gpl2;

The attribute is deprecated, either `gpl2Only` or `gpl2Plus` then?
