From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 12:20:44 +0000
Message-ID: <333321.rc1711364098@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.6ef89f3d1480@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.6ef89f3d1480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711364098
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-dfttest/package.nix b/pkgs/by-name/va/vapoursynth-dfttest/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Plugin for VapourSynth: dfttest";
> +    homepage = "https://github.com/HomeOfVapourSynthEvolution/VapourSynth-DFTTest";
> +    license = with lib.licenses; [ gpl3Plus ];
> +    maintainers = with lib.maintainers; [ snaki ];
> +    platforms = lib.platforms.x86_64;

Looking at the code, I believe it might build successfully on non‐x86, although without the x86‐specific optimisations. Do you think it would be useful without those, and if so, would you be able to give it a try?
