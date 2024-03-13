From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Wed, 13 Mar 2024 20:31:48 +0000
Message-ID: <295600.rc1523877959@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523760472@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523760472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1523877959
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    description = "Qt-based GUI to use your ProtonMail account with your local e-mail client";
> +    longDescription = ''
> +      An application that runs on your computer in the background and seamlessly encrypts
> +      and decrypts your mail as it enters and leaves your computer.
> +
> +      To work, use secret-service freedesktop.org API (e.g. Gnome keyring) or pass.
> +    '';
> +    mainProgram = "protonmail-bridge";

I meant changing the executable and this also represent the name of the "main exec
utable" IIUC so if it changes this should also change. 

Not sure if it should be a big concern or not though, for instance the name clash would be a problem if installing both packages via system packages.
