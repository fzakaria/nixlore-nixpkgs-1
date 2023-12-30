From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Sat, 30 Dec 2023 11:49:55 +0000
Message-ID: <272569.c1872512399@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1872512399
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, to address the cudaSupport failure, I went ahead and created https://github.com/NixOS/nixpkgs/pull/277709
this might not solve the whole problem, but hopefully at least part of it.
