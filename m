From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 14:50:59 +0000
Message-ID: <333321.rc1711617406@nixpkgs.nixlore.dev>
In-Reply-To: <333321.rc1711370121@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.rc1711370121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711617406
X-GitHub-Login: snaakey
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

removed the GPL 2 avisynth code
