From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: using software graphics instead of dedicated GPU
Date: Thu, 17 Apr 2025 12:28:52 +0000
Message-ID: <382971.c2812717166@nixpkgs.nixlore.dev>
In-Reply-To: <382971@nixpkgs.nixlore.dev>
References: <382971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382971#issuecomment-2812717166
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ssoouurrggrraappeess 
If you have a dGPU and iGPU in the same device, this could be intended behavior. Try setting the `DRI_PRIME` environment variable to `1` either system-wide or in PrismLauncher settings.
