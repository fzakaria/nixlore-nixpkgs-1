From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 18:40:43 +0000
Message-ID: <351734.rc1827041813@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1818168019@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1818168019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827041813
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh b/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh
> @@ -21,4 +24,4 @@ EOF
>      echo "Finished executing pythonOutputDistPhase"
>  }
>  
> -preFixupPhases+=" pythonOutputDistPhase"
> +appendToVar preFixupPhases pythonOutputDistPhase

> I'll clean them in another PR.

I opened #352709 to address them.
