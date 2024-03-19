From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Tue, 19 Mar 2024 08:50:33 +0000
Message-ID: <296127.rc1529958258@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1528793036@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1528793036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1529958258
X-GitHub-Login: rsniezek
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

I agree, I'm also skeptical. But it's not my place to declare other licence than the upstream. So unless proton team gives me a response with different license, this has to stay for now.
