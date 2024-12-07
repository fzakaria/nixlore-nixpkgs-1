From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 16:22:31 +0000
Message-ID: <362844.c2525234085@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525234085
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. FWIW I did this in [sql](https://github.com/NixOS/nixpkgs/commit/7ddcf2fafdde4bc5381fd5ee35afb192aca541cd) and added stats [ex1](https://github.com/paparodeo/nixpkgs/actions/runs/12237325415), [ex2](https://github.com/paparodeo/nixpkgs/actions/runs/12237323935), [ex3](https://github.com/paparodeo/nixpkgs/actions/runs/12237322673), [ex4](https://github.com/paparodeo/nixpkgs/actions/runs/12237321764).

I think the rebuilds should be done by paths rather than attributes given there is a many to one mapping of attrs to paths. ofborg will treat a new for platform path as a new package (it gets the new package label).
