From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: symlink package config specification file into sdl.pc
Date: Sun, 09 Mar 2025 06:41:59 +0000
Message-ID: <388304.c2708699686@nixpkgs.nixlore.dev>
In-Reply-To: <388304@nixpkgs.nixlore.dev>
References: <388304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388304#issuecomment-2708699686
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested this PR against https://github.com/NixOS/nixpkgs/pull/384912 switching back to `pkg-config` and dropping the custom `preConfigure` phase, works perfectly.
