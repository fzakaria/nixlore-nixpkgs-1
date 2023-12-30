From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Sat, 30 Dec 2023 06:00:34 +0000
Message-ID: <277597.rc1438476977@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1438397076@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1438397076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438476977
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/bin $out/man/man1
> +    install -m 755 mgitstatus $out/bin/${pname}
> +    install mgitstatus.1 $out/man/man1
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Oh, I thought this needed to be specified when a derivation provides multiple binaries. TIL otherwise.
