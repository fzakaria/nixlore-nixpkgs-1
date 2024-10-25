From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Fri, 25 Oct 2024 16:17:47 +0000
Message-ID: <351028.c2438244363@nixpkgs.nixlore.dev>
In-Reply-To: <351028@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But also, maybe it would be better to just use 1.82.0 on all platforms for this release, to avoid confusing divergences like this? I'm pretty sure the comment above that says "MUST be one version prior" is not accurate, because my understanding is that rustc also always supports building a released compiler with itself.

Correct, the Rust compiler must be able to build itself.
