From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Thu, 23 Jan 2025 10:02:31 +0000
Message-ID: <375910.c2609380256@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2609380256
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with the same GPU. This used to work and has broken at some point with a nixpkgs update.

I am using `services.ollama.package = pkgs.ollama-rocm`. If I set `acceleration = "rocm"` instead, it tries to compile, but it fails due to #375745 

I am going to try that again once #375745 is fixed.
