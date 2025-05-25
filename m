From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 25 May 2025 18:20:39 +0000
Message-ID: <410846.rc2106272168@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.b6529db3f2d9@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.b6529db3f2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2106272168
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfclient/package.nix b/pkgs/by-name/cf/cfclient/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --set XDG_CURRENT_DESKTOP "Wayland" \
> +      ''${qtWrapperArgs[@]}
> +  '';
> +
> +  meta = {
> +    description = "Host applications and library for Crazyflie drones written in Python";
> +    homepage = "https://github.com/bitcraze/crazyflie-clients-python";
> +    license = lib.licenses.gpl3;

Please use gpl3Only or later.
