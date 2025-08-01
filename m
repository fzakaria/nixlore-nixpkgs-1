From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Fri, 01 Aug 2025 18:57:59 +0000
Message-ID: <415771.c3145486761@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3145486761
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dont wanna be that guy,

Np, it's fine to ask :)



> but i'd be happy to know if this is ready to be merged? thanks!

Last time I tried, disabling metal shaders precompilation was not working, the build on `aarch64-darwin` was still failing.
See https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3015820458
