From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on NVIDIA GPU
Date: Sun, 10 Nov 2024 17:43:19 +0000
Message-ID: <342274.c2466822752@nixpkgs.nixlore.dev>
In-Reply-To: <342274@nixpkgs.nixlore.dev>
References: <342274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342274#issuecomment-2466822752
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed it with setting `nixpkgs.config.cudaSupport = true` either globally or using overlay for this package

I already had that setting on, still it does not show nvidia dGPU.
