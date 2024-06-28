From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 17:34:43 +0000
Message-ID: <288931.rc1659098016@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1652572665@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1652572665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1659098016
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ${src} $out/bin/choose
> +    chmod +x $out/bin/choose
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Fuzzy matcher for OS X that uses both std{in,out} and a native GUI";

> Which last commit? It should be squashed...

Sorry, meant the most recent force-pushed/amended commit.

> Where is the changelog?

I must have switched machines and removed the changelog by force-pushing changes. Sorry, it's there now!
