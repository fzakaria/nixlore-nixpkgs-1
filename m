From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waveterm: 0.10.1 -> 0.10.4
Date: Tue, 31 Dec 2024 19:25:34 +0000
Message-ID: <367119.rc1900242807@nixpkgs.nixlore.dev>
In-Reply-To: <367119.patch.8a355101a5a1@nixpkgs.nixlore.dev>
References: <367119@nixpkgs.nixlore.dev> <367119.patch.8a355101a5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367119#discussion_r1900242807
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
> @@ -28,44 +27,19 @@
> [...]
>    selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
>    pname = "waveterm";
> -  version = "0.10.1";
> +  version = "0.10.4";
> +
>    passthru.updateScript = ./update.sh;
>  
> -  desktopItems = [

is is installed by the software now ?
