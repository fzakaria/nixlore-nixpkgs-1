From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 20 Jan 2024 01:22:13 +0000
Message-ID: <282184.c1901555404@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1901555404
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm interesting... ooc what gpu are you trying to use? have you confirmed that the cuda capabilities specified in your flake are compatible with your gpu?
