From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 04 Jun 2024 02:06:18 +0000
Message-ID: <268378.rc1625239368@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617932513@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617932513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1625239368
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    #   else torch
> +    # )
> +    # torchsde
> +    torchvision-bin
> +    # torchaudio
> +    (transformers.override { torch = pytorch-bin; })
> +    (safetensors.override { torch = pytorch-bin; })
> +    (accelerate.override { torch = pytorch-bin; })

Thanks!  Yes this is the guidance I was looking for because I knew it was wrong.  I'll give this a try and see if it still works for me.
