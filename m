From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcipmitool: init at 2.27.2
Date: Wed, 10 Jan 2024 12:47:56 +0000
Message-ID: <279957.rc1447341516@nixpkgs.nixlore.dev>
In-Reply-To: <279957.patch.d3c1e29cfc49@nixpkgs.nixlore.dev>
References: <279957@nixpkgs.nixlore.dev> <279957.patch.d3c1e29cfc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279957#discussion_r1447341516
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smcipmitool/default.nix b/pkgs/applications/misc/smcipmitool/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ fontconfig gcc-unwrapped.lib ]}" \
> +      --prefix PATH : "$out/jre/bin:${iputils}/bin:${psmisc}/bin" \
> +      --add-flags "-jar $out/SMCIPMITool.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

fill this accordingly
