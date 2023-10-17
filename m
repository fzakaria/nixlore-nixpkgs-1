From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai-triton: narrow the definition of broken
Date: Tue, 17 Oct 2023 15:37:44 +0000
Message-ID: <261654.c1766675590@nixpkgs.nixlore.dev>
In-Reply-To: <261654@nixpkgs.nixlore.dev>
References: <261654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261654#issuecomment-1766675590
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261654 --extra-nixpkgs-config '{
        allowUnfree = true;
        cudaSupport = true;
        cudaCapabilities = [ "8.9" ];
    }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
