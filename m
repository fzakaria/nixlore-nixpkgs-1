From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: fix build with CUDA 12.4
Date: Mon, 27 May 2024 22:12:35 +0000
Message-ID: <314711.r2081497277@nixpkgs.nixlore.dev>
In-Reply-To: <314711@nixpkgs.nixlore.dev>
References: <314711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314711#pullrequestreview-2081497277
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The switch from `{...}@inputs: let ... in ...` to `{ ... }: let ... in let ... in` is arbitrary, one could just as well keep `@inputs` and a single let-in. Otherwise LGTM

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
