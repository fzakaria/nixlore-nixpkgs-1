From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] electron: fix build
Date: Tue, 11 Jun 2024 19:54:06 +0000
Message-ID: <318857.c2161502693@nixpkgs.nixlore.dev>
In-Reply-To: <318857@nixpkgs.nixlore.dev>
References: <318857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318857#issuecomment-2161502693
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, on some versions electron builds are still regressing (since nixpkgs master):
> https://hydra.nixos.org/eval/1806937?filter=electron&compare=1806929#tabs-now-fail

Some patches probably need to be backported to get it to build with LLVM 18,
e.g. https://webrtc.googlesource.com/src/+/267f9bdd53a37d1cbee760d5af07880198e1beef%5E%21/
