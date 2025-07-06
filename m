From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Sun, 06 Jul 2025 14:57:45 +0000
Message-ID: <366109.c3041897743@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-3041897743
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NVIDIA/nvidia-container-toolkit/pull/947 was merged, `nvidia-container-toolkit` version `v1.18.0-rc.1` is the first one to contain this commit.

As soon as we get a final `v1.18.0` I'll have a look at it to confirm if it fixes this problem.
