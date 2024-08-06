From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Tue, 06 Aug 2024 12:10:46 +0000
Message-ID: <329836.c2271139694@nixpkgs.nixlore.dev>
In-Reply-To: <329836@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#issuecomment-2271139694
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CPU version build fine, but CUDA fails with:

It's odd, because the changed CMake regex:

https://github.com/pytorch/pytorch/pull/123243/commits/fb8cd2dbf4816b697580dfa888d0484c1c1c8df7

is part of 2.4.0.
