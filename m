From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 12:25:02 +0000
Message-ID: <333321.rc1711370121@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.1e2ee48fb1a3@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.1e2ee48fb1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711370121
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix b/pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rm -rf KNLMeansCL/vapoursynth
> +    ln -s ${vapoursynth}/include/vapoursynth KNLMeansCL/vapoursynth
> +  '';
> +
> +  meta = {
> +    description = "Plugin for VapourSynth: knlmeanscl";
> +    homepage = "https://github.com/Khanattila/KNLMeansCL";
> +    license = with lib.licenses; [ gpl3Plus ];

There is some code licenced under GPL 2+. Not sure if it makes sense to point that out explicitly – I believe it is permissible to treat the whole as GPL 3+.
