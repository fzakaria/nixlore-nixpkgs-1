From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Sat, 04 Jan 2025 16:05:20 +0000
Message-ID: <351032.c2571343178@nixpkgs.nixlore.dev>
In-Reply-To: <351032@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#issuecomment-2571343178
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated. Since there still doesn't seem to be an agreement on how to handle cross-compilation for generating shell completions and documentation, I've stuck with the current consensus and skip those steps based on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
