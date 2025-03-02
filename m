From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 02 Mar 2025 02:12:38 +0000
Message-ID: <367695.c2692517342@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2692517342
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My current one is this from python3.12-tensilelite failing hipblaslt-gfx1030 (trying to rebuild tinygrad)... 

We should be able to fix this by defaulting the withHipBlasLT switch GZGavinZhao added to false if there aren't any gfx9/gfx11 targets selected.
