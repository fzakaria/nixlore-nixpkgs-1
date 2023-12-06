From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevpn: 2.0.1 -> 2.1.0
Date: Wed, 06 Dec 2023 19:56:35 +0000
Message-ID: <268649.rc1417910217@nixpkgs.nixlore.dev>
In-Reply-To: <268649.rc1401325000@nixpkgs.nixlore.dev>
References: <268649@nixpkgs.nixlore.dev> <268649.rc1401325000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268649#discussion_r1417910217
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevpn/default.nix b/pkgs/applications/networking/cluster/kubevpn/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo   = "kubevpn";
>      rev    = "v${version}";
> -    sha256 = "sha256-vlUR/fr/PFUBzvxebssrcUgfgnDpFuLuJOl5SBEMKR8=";
> +    sha256 = "sha256-TWvXXwEOAxku2+pesk8tSebRnrCwhwfiHpke/c9InWM=";
>    };
>  
> -  vendorHash = "sha256-EcHHSOAr93M2kPhEaZSpvpZCq4pi1NCedo9hw1Mn0a4=";
> +  vendorHash = null;

The bot must have detected that the dependencies are vendored.
