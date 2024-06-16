From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: remove rocblas override
Date: Sun, 16 Jun 2024 13:58:28 +0000
Message-ID: <320202.c2171674911@nixpkgs.nixlore.dev>
In-Reply-To: <320202@nixpkgs.nixlore.dev>
References: <320202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320202#issuecomment-2171674911
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyway, are you aware that the ollama-rocm build is currently failing because of the rocblas override
> 
> No, I was not aware of this, thank you for telling me. I had just now tested ollama-rocm and was confused as to why rocblas wasn't cached and was being built locally. Now I understand why.
> 
> Do you know of any way to increase hydra's build limits?

This has been a pain point for years, basically there is no way increase hydra's build limits per derivation. You would need to increase build limits for all packages in nixpkgs.
