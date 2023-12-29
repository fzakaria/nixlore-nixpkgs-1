From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1671 -> 1710
Date: Fri, 29 Dec 2023 03:00:55 +0000
Message-ID: <277451.c1871693126@nixpkgs.nixlore.dev>
In-Reply-To: <277451@nixpkgs.nixlore.dev>
References: <277451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277451#issuecomment-1871693126
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building with rocmSupport, openblasSupport, and openclSupport.

Did not test cudaSupport.

Tested running ollama with openblasSupport and rocmSupport builds.

To build with config.rocmSupport true, you will also need https://github.com/NixOS/nixpkgs/pull/277415 (overriding both rocmSupport and openblasSupport currently still works if config.rocmSupport is not true).
