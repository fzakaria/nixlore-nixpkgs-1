From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Tue, 19 Mar 2024 13:15:37 +0000
Message-ID: <296127.rc1530344321@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1528793036@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1528793036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1530344321
X-GitHub-Login: fin444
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

Typically Proton tends to be rather slow in getting things done, and this is only the "beta period" (as described by them). I assume a source release will be coming in the future, once they eventually get to it. If you look on their GitHub, there are a large number of projects with open source licenses, that do have the source published.
