From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sun, 17 Dec 2023 15:41:22 +0000
Message-ID: <268299.rc1429193947@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1429172464@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1429172464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1429193947
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D keymapp "$out/bin/${pname}"
> +    install -Dm644 ${./keymapp.png} "$out/share/pixmaps/keymapp.png"

Or alternative we could ask ZSA if they can provide a image source?
If you don't like to, i can send them a mail about that.
