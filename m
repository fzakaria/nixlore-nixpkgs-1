From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 15:36:11 +0000
Message-ID: <296127.rc1528793036@nixpkgs.nixlore.dev>
In-Reply-To: <296127.r1943438782@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.r1943438782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528793036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --set-default ELECTRON_IS_DEV 0 \
> +      --inherit-argv0
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop application for Mail and Calendar, made with Electron";
> +    homepage = "https://github.com/ProtonMail/inbox-desktop";
> +    license = licenses.gpl3Plus;

Is it currently possible to obtain the source code under this license?
