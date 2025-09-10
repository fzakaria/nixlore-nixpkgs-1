From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: Failed to start server
Date: Wed, 10 Sep 2025 15:00:09 +0000
Message-ID: <389898.c3275369130@nixpkgs.nixlore.dev>
In-Reply-To: <389898@nixpkgs.nixlore.dev>
References: <389898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389898#issuecomment-3275369130
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /usr/lib/wsl/lib/libcuda.so: cuda driver library init failure: 304

You are using CUDA from WSL not from Nix
