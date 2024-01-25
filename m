From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Thu, 25 Jan 2024 16:48:16 +0000
Message-ID: <264621.c1910596310@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1910596310
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> and maybe you need some environment variables too, I forget:
> 
> ```nix
>   environment.sessionVariables = {
>     INTEL_MEDIA_RUNTIME= "ONEVPL";
>     LIBVA_DRIVER_NAME = "iHD";
>     ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu]);
>   };
> ```

Yeah I was overriding the build flags but I haven't set the envoirment variables. Thanks.
