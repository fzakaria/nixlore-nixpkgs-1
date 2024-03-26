From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.12.5p2 -> 1.13.2
Date: Tue, 26 Mar 2024 22:14:42 +0000
Message-ID: <283809.c2021561541@nixpkgs.nixlore.dev>
In-Reply-To: <283809@nixpkgs.nixlore.dev>
References: <283809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283809#issuecomment-2021561541
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds. Does it work for you @tomodachi94 ?

On second thought, could this be changed to a `fetchpatch` from [this commit](https://github.com/MCJack123/sanjuuni/commit/f2164bc18935bcf63ee5b0a82087bc91f7fd258d.patch), which was just merged into upstream earlier today? The C++ version update is applied more consistently, including updating the `./configure` script to fully run its checks for C++17.
