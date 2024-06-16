From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sun, 16 Jun 2024 04:02:16 +0000
Message-ID: <319969.c2171035871@nixpkgs.nixlore.dev>
In-Reply-To: <319969@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#issuecomment-2171035871
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, CI indicates that libflux [fails to build on aarch64](https://logs.ofborg.org/?key=nixos/nixpkgs.319969&attempt_id=86a484fb-4534-4b56-b8df-d9427b690357)
