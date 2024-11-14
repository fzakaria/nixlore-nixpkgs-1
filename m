From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.12.3 -> 9.14.2
Date: Thu, 14 Nov 2024 19:06:40 +0000
Message-ID: <355664.c2477204652@nixpkgs.nixlore.dev>
In-Reply-To: <355664@nixpkgs.nixlore.dev>
References: <355664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355664#issuecomment-2477204652
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason Tauri packages are failing with nixpkgs-review, but not when built individually. We can observe the same behavior in #346277

It seems like this is some problem when running cargo-tauri.hook in an emulated environment.
