From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Mon, 08 Apr 2024 22:36:52 +0000
Message-ID: <301180.c2043753508@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2043753508
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker I just found `magma` failing to compile as well, complaining about missing `nvcc` when `cudaSupport = true`.
