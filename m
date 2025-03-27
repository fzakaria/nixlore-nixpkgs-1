From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 01:01:46 +0000
Message-ID: <391455.rc2015203398@nixpkgs.nixlore.dev>
In-Reply-To: <391455.rc2015169794@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.rc2015169794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2015203398
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "A CLI/GUI tool to create, read, and write several pack file formats.";
> +    homepage = "https://github.com/craftablescience/VPKEdit";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ srp ];

Maybe? The CLI and GUI have separate executables, should I set it to the CLI?
