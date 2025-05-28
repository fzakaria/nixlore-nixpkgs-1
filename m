From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Wed, 28 May 2025 15:29:15 +0000
Message-ID: <402112.c2916767602@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2916767602
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled it with ROCm. It works, runs, puts load on my GPU, and generates images. Seems to work fine with AMD GPUS.

At least it works with the little RX 7700S in laptop, with `config.rocmSupport = true;`
