From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pkg-tools: init at 0.10.0
Date: Tue, 06 May 2025 19:37:57 +0000
Message-ID: <404629.c2855737515@nixpkgs.nixlore.dev>
In-Reply-To: <404629@nixpkgs.nixlore.dev>
References: <404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404629#issuecomment-2855737515
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you can disable some test and they should work. May need to use [testers.runCommand](https://nixos.org/manual/nixpkgs/unstable/#tester-runCommand) though if it needs network access. That can do done later though, versionCheck would be a good smoke test though.
