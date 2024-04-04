From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsdd: 0.7.1 -> 0.8
Date: Thu, 04 Apr 2024 10:58:20 +0000
Message-ID: <301463.rc1551456998@nixpkgs.nixlore.dev>
In-Reply-To: <301463.patch.95dd498dd7fa@nixpkgs.nixlore.dev>
References: <301463@nixpkgs.nixlore.dev> <301463.patch.95dd498dd7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301463#discussion_r1551456998
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wsdd/default.nix b/pkgs/servers/wsdd/default.nix
> @@ -17,12 +17,6 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ python3 ];
>  
> -  patches = [
> -    # Increase timeout to socket urlopen
> -    # See https://github.com/christgau/wsdd/issues/80#issuecomment-76848906
> -    ./increase_timeout.patch

Would you mind removing this patch?
