From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Thu, 07 Dec 2023 10:32:25 +0000
Message-ID: <272554.rc1418741390@nixpkgs.nixlore.dev>
In-Reply-To: <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev> <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#discussion_r1418741390
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "Open-source electronics prototyping platform";
> +    homepage = "https://www.arduino.cc/en/software";
> +    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
> +    license = licenses.agpl3;
> +    mainProgram = "arduino-ide";
> +    maintainers = with maintainers; [ clerie ];
> +    platforms = [ "x86_64-linux" ];

note(non-blocking): I'm aware you mentioned you want to use the AppImage as a source, because building from source may be painful.
There is, however, a darwin build, too. So it might one day be worth putting in the effort to build it for both platforms.

I don't feel strongly about this, just wanted to leave the note here.
Maybe it's a good idea to add a todo comment for darwin?
