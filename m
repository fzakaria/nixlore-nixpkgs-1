From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.3.5 -> 24.0.1
Date: Thu, 22 Feb 2024 01:15:56 +0000
Message-ID: <289051.c1958486054@nixpkgs.nixlore.dev>
In-Reply-To: <289051@nixpkgs.nixlore.dev>
References: <289051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289051#issuecomment-1958486054
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Man, memstream on x86_64-darwin again :-( https://hydra.nixos.org/build/250348311/nixlog/1/tail
> 
> EDIT: I fail to see why it happened this time.

This happened https://gitlab.freedesktop.org/mesa/mesa/-/commit/c0dd2eabaaca939883a6c9b73ea7bfc476907e36
Let's address that in #290525
