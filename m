From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Wed, 13 Nov 2024 04:40:26 +0000
Message-ID: <339370.rc1839381851@nixpkgs.nixlore.dev>
In-Reply-To: <339370.patch.212d8f6954c2@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev> <339370.patch.212d8f6954c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#discussion_r1839381851
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -8,37 +8,32 @@
> [...]
> +    hash = "sha256-mRC/dGkpmKBQ2euyCOOvOkN+LUOHW1p1L/VQ4bWSUpY";
>      fetchSubmodules = true; # It vendors BSIPA-Linux
>    };
>  
>    dotnet-sdk = with dotnetCorePackages; combinePackages [
> -    sdk_7_0
> +    sdk_8_0
>      sdk_6_0

Do we still need this?
