From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 2.0.3 -> 2.1.1
Date: Tue, 27 Aug 2024 19:50:21 +0000
Message-ID: <334044.c2313383658@nixpkgs.nixlore.dev>
In-Reply-To: <334044@nixpkgs.nixlore.dev>
References: <334044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334044#issuecomment-2313383658
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I can't trace the build logs in hydra to see when the job began to fail because cudaSupport isn't the default. Would it be appropriate to add an alias for xgboostWithCuda to start monitoring the build in hydra?

@ConnorBaker - Could you point me in the right direction? My impression is something changed in nixpkgs CUDA stuff, and I'm not sure where to start.
