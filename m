From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ucc with CUDA on unstable-small
Date: Tue, 31 Dec 2024 12:39:50 +0000
Message-ID: <369226.c2566416811@nixpkgs.nixlore.dev>
In-Reply-To: <369226@nixpkgs.nixlore.dev>
References: <369226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369226#issuecomment-2566416811
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is related to the incompatibility of the CUDA toolkit with the latest gcc compilers. I am not convinced this should be fixed at the level of the `ucc` package as wide variety of packages with CUDA support face this problem.
Maybe @NixOS/cuda-maintainers have an idea?
