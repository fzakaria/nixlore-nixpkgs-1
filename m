From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sat, 18 Nov 2023 20:34:26 +0000
Message-ID: <268088.rc1398268513@nixpkgs.nixlore.dev>
In-Reply-To: <268088.patch.105686252018@nixpkgs.nixlore.dev>
References: <268088@nixpkgs.nixlore.dev> <268088.patch.105686252018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268088#discussion_r1398268513
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [
> +    makeShellWrapper
> +    wrapQtAppsHook
> +    cmake
> +    qtbase
> +    qtwebengine
> +    knotifications
> +    kxmlgui

These should probably be in buildInputs.
