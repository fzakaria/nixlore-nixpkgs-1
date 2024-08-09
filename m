From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 15:15:34 +0000
Message-ID: <333321.rc1711658154@nixpkgs.nixlore.dev>
In-Reply-To: <333321.rc1711387856@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.rc1711387856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711658154
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-wnnm/package.nix b/pkgs/by-name/va/vapoursynth-wnnm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    description = "Plugin for VapourSynth: wnnm";
> +    homepage = "https://github.com/WolframRhodium/VapourSynth-WNNM";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ snaki ];
> +    platforms = lib.platforms.x86_64;

Not sure how useful the non-avx2 variant is. I will leave it at x86-64 only for now.
