From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Tue, 21 Jan 2025 03:18:57 +0000
Message-ID: <367695.c2603544729@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2603544729
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I believe you still need https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f for `tensile`.

You may also need https://github.com/GZGavinZhao/Tensile/commit/9e14d5a00a096bddac605910a0e4dfb4c35bb0d5 if you're getting permission denied errors when building rocBLAS.
