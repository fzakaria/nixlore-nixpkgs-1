From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Mon, 11 Dec 2023 00:00:28 +0000
Message-ID: <273383.rc1421844379@nixpkgs.nixlore.dev>
In-Reply-To: <273383.rc1421816514@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.rc1421816514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421844379
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInput = [stdenv.cc];
> +
> +  meta = {
> +    description = "A simple program that provides DBus interface to control display temperature and brightness under wayland without flickering.";
> +    homepage = "https://github.com/MaxVerevkin/wl-gammarelay-rs";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "wl-gammarelay-rs";
> +    maintainers = with lib.maintainers; [quantenzitrone];

well, the draft implementation doesn't fully adhere to the RFC
piegamesde implemented that change during an ongoing discussion https://github.com/NixOS/rfcs/pull/166#discussion_r1409883742
