From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Mon, 02 Dec 2024 19:04:30 +0000
Message-ID: <339370.rc1866460698@nixpkgs.nixlore.dev>
In-Reply-To: <339370.patch.212d8f6954c2@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev> <339370.patch.212d8f6954c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#discussion_r1866460698
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -8,37 +8,34 @@
> [...]
>      fetchSubmodules = true; # It vendors BSIPA-Linux
>    };
>  
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [
> -    sdk_7_0
> -    sdk_6_0
> -  ];
> +  dotnet-sdk =

In my testing of v0.0.6 I was able to use just `sdk_8_0` instead of combining 6 and 8.  Maybe give that a try?
