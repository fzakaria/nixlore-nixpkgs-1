From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:25:40 +0000
Message-ID: <308097.c2366904339@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366904339
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I do have cudaSupport enabled. I’m on NVidia 560.35.03, apparently on CUDA 12.4. Kernel 6.10.10.

I wonder if that's why.. I had `cudaSupport` enabled but ever since #339619 happened, enabling cuda support completely breaks my nix install altogether 😬
