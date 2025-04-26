From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sat, 26 Apr 2025 21:21:24 +0000
Message-ID: <383191.rc2061623730@nixpkgs.nixlore.dev>
In-Reply-To: <383191.rc2061603832@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev> <383191.rc2061603832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#discussion_r2061623730
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pyannote-audio,
> +  torch,
> +  torchaudio,
> +  transformers,
> +
> +  cudaSupport ? torch.cudaSupport,
> +
> +  pkgs,

I hope you don't mind that I keep `pkgs.ffmpeg`? I'm slightly worried about a name collision, should a python module called `ffmpeg` ever be added to nixpkgs.
