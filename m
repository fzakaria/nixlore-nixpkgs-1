From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Mon, 21 Apr 2025 12:31:43 +0000
Message-ID: <366109.c2818322552@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2818322552
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related issue upstream: [NVIDIA/nvidia-container-toolkit#944](https://github.com/NVIDIA/nvidia-container-toolkit/issues/944)

Oh, I wonder if this is a good time to talk about removing the `ldconfig` assumption again.
