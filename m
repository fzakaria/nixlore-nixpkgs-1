From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sat, 25 May 2024 05:26:14 +0000
Message-ID: <307444.rc1614360252@nixpkgs.nixlore.dev>
In-Reply-To: <307444.rc1614358887@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev> <307444.rc1614358887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1614360252
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "A modified web browser that helps in responsive web development";
> +    mainProgram = "responsively-desktop";
> +    homepage = "https://responsively.app/";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ kashw2 ];
> +    platforms = [ "x86_64-linux" ];

Fixed in https://github.com/NixOS/nixpkgs/pull/307444/commits/f2d2c35f6ff3e376ab4015134e1afedd56951833
