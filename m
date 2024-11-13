From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Wed, 13 Nov 2024 04:49:58 +0000
Message-ID: <339370.rc1839387611@nixpkgs.nixlore.dev>
In-Reply-To: <339370.rc1839381851@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev> <339370.rc1839381851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#discussion_r1839387611
X-GitHub-Login: ImUrX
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

it should, i didnt try removing it now but the submodule hasnt been updated for 2 years.
from what i understand thats the reason why this is needed
