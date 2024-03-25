From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.12.5p2 -> 1.13.2
Date: Mon, 25 Mar 2024 22:02:12 +0000
Message-ID: <283809.c2018996543@nixpkgs.nixlore.dev>
In-Reply-To: <283809@nixpkgs.nixlore.dev>
References: <283809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283809#issuecomment-2018996543
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with `sanjuuni` is poco 0.13.x's minimum supported c++ version is 17, while even the latest version of sanjuuni tries to build everything with c++11.
