From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 11:51:40 +0000
Message-ID: <333321.rc1711325481@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.8ee98294a629@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.8ee98294a629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711325481
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo_f3kdb/package.nix b/pkgs/by-name/ne/neo_f3kdb/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Plugin for VapourSynth: neo_f3kdb";
> +    homepage = "https://github.com/HomeOfAviSynthPlusEvolution/neo_f3kdb";
> +    license = with lib.licenses; [ gpl3Plus ];

Looking at the individual source files, this also appears to be a mix of GPL 2+ and GPL 3+.
