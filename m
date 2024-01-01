From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Mon, 01 Jan 2024 23:53:13 +0000
Message-ID: <278162.rc1439101956@nixpkgs.nixlore.dev>
In-Reply-To: <278162.rc1439097234@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.rc1439097234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1439101956
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -m 644 mirror.list $out/etc/mirror.list
> +    mkdir -p $out/var/spool/apt-mirror/{mirror,skel,var}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A small tool that provides ability to mirror any parts (or even all) of Debian and Ubuntu GNU/Linux distributions or any other apt sources which typically provided by open source developers";

What about "A tool that provides the ability to mirror any parts of apt sources"?

But your suggestion is nice enough.
