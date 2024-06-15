From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sat, 15 Jun 2024 18:30:14 +0000
Message-ID: <319969.c2170475766@nixpkgs.nixlore.dev>
In-Reply-To: <319969@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#issuecomment-2170475766
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also included the patch for `influxdb`. I updated to the latest patch version `v1.10.7`, but there is a new minor version `v1.11.5` that I'm not sure if we want to update to yet.

Result of `nixpkgs-review pr 319969` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- influxdb
- influxdb2
- influxdb2-server
