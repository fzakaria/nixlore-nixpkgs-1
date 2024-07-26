From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keeotp2: init at 1.5.9
Date: Fri, 26 Jul 2024 13:12:16 +0000
Message-ID: <278107.rc1693042797@nixpkgs.nixlore.dev>
In-Reply-To: <278107.patch.319b97cb9fa3@nixpkgs.nixlore.dev>
References: <278107@nixpkgs.nixlore.dev> <278107.patch.319b97cb9fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278107#discussion_r1693042797
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix b/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    };
> +
> +    meta = with lib; {
> +      description = "KeeOtp2 is a plugin for KeePass. It provides a form to display one time passwords and is fully compatible with the built-in OTP function.";
> +      homepage    = "https://github.com/tiuub/KeeOtp2";
> +      platforms   = with lib.platforms; linux;
> +      license     = licenses.mit;
> +      maintainers = [ ];

Please put yourself as maintainer. [See here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md). Keep in mind, the commit should have the commit message `maintainers: add yourname`.
