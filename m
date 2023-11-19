From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 09:15:47 +0000
Message-ID: <268378.rc1398361267@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398361267
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cp ${executable}/bin/comfyui $out/bin/comfyui
> +    substituteInPlace $out/bin/comfyui --replace "\$out" "$out"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/comfyanonymous/ComfyUI";
> +    description = "The most powerful and modular stable diffusion GUI with a graph/nodes interface.";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3;
    platforms = platforms.all;
```
You should probably add yourself as a maintainer, or find someone to maintain this package.
