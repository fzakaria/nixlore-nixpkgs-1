From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: using software graphics instead of dedicated GPU
Date: Tue, 01 Apr 2025 10:27:31 +0000
Message-ID: <382971.c2768907560@nixpkgs.nixlore.dev>
In-Reply-To: <382971@nixpkgs.nixlore.dev>
References: <382971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382971#issuecomment-2768907560
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa should default to the GPU your compositor is running on.
If your compositor runs on the iGPU, but the game renders on the dGPU, it would need to copy every frame to the iGPU to output it to your display.
Do you have your display plugged into your dGPU?
