From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uamqp: 1.6.9 -> 1.6.11
Date: Sun, 03 Nov 2024 09:25:59 +0000
Message-ID: <353152.c2453341673@nixpkgs.nixlore.dev>
In-Reply-To: <353152@nixpkgs.nixlore.dev>
References: <353152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353152#issuecomment-2453341673
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try pulling in https://github.com/Azure/azure-uamqp-python/pull/411 and rebuilding? Currently, it fails for me on aarch64-darwin due to https://github.com/Azure/azure-uamqp-python/issues/386.
