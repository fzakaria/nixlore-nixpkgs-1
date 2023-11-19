From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 09:13:04 +0000
Message-ID: <268378.rc1398360929@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398360929
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    pyyaml
> +    pillow
> +    scipy
> +    psutil
> +    tqdm
> +  ]);
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
