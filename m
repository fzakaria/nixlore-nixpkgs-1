From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dformat: init at 0.15.2
Date: Fri, 25 Apr 2025 15:33:11 +0000
Message-ID: <401429.rc2060467310@nixpkgs.nixlore.dev>
In-Reply-To: <401429.patch.fc81f11cc158@nixpkgs.nixlore.dev>
References: <401429@nixpkgs.nixlore.dev> <401429.patch.fc81f11cc158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401429#discussion_r2060467310
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dformat/package.nix b/pkgs/by-name/df/dformat/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/dfmt -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

using with lib is generally frowned upon
