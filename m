From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 14:52:16 +0000
Message-ID: <278969.c1892321058@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1892321058
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although `nvidia-smi` works in the case I described, having an application relying on CUDA (e.g. `ludwigai/ludwig-gpu:latest`) does not identify the GPU's. I fear this might have to do with the removal of the `update-ldcache` hook, but I might be wrong.

I will keep this PR updated with what I find.
