From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_tile: 0.6.1+unstable=2023-03-09 -> 0.7.0
Date: Sat, 13 Jan 2024 05:33:20 +0000
Message-ID: <275893.c1890326658@nixpkgs.nixlore.dev>
In-Reply-To: <275893@nixpkgs.nixlore.dev>
References: <275893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275893#issuecomment-1890326658
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `x86_64-darwin`/`aarch64-darwin` builds are failing because the `mapnik` package is not able to build under those environments.
