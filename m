From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Fri, 07 Mar 2025 13:56:59 +0000
Message-ID: <387888.rc1985104128@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc1985077098@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc1985077098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1985104128
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  buildInputs = [
> +    pkgs.libudev-zero
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

I've removed it, however just for my curiousity & understanding, could you elaborate why it increases eval times? I'd appreciate a reference to the good practice(s) as well, it is my first `nixpkgs` contribution! :)
