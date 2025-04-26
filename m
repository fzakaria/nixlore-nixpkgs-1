From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_17: 17.4.2 -> 17.4.5; teleport_16: 16.5.0 -> 16.5.3; teleport_15: 15.4.30 -> 15.4.33
Date: Sat, 26 Apr 2025 17:24:25 +0000
Message-ID: <401346.c2832453950@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346#issuecomment-2832453950
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT, it is already broken for aarch64-darwin right now, so merging this would not be a regression, right?

I personally cannot test this, but it built up until now every time I updated. @techknowlogick always tested this architecture.
It is x84_64-darwin that is broken and known to be broken in stable.
