From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 15:05:49 +0000
Message-ID: <373234.rc1918723737@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1918704217@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1918704217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918723737
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -68,6 +68,8 @@ let
>    enableRocm = rocmRequested && stdenv.hostPlatform.isLinux;
>    enableCuda = cudaRequested && stdenv.hostPlatform.isLinux;
>  
> +  enableGPU = (enableRocm || enableCuda) && stdenv.hostPlatform.isLinux;

I would agree with you @abysssol
