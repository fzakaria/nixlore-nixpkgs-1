From: "mudler" <mudler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.16.0 -> 2.17.1
Date: Thu, 27 Jun 2024 15:53:02 +0000
Message-ID: <321699.c2195081693@nixpkgs.nixlore.dev>
In-Reply-To: <321699@nixpkgs.nixlore.dev>
References: <321699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321699#issuecomment-2195081693
X-GitHub-Login: mudler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :wave: LocalAI author here - it might be needed to set `CUDA_LIBPATH` to point to the CUDA libpath in order to have libcuda.so linked properly. (I'm not a NixOS user so I can't test this, but probably can help @ck3d debugging it if interested in having help!)
