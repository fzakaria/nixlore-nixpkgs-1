From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.cryptpad
Date: Sun, 05 Jan 2025 08:46:49 +0000
Message-ID: <370717.c2571549641@nixpkgs.nixlore.dev>
In-Reply-To: <370717@nixpkgs.nixlore.dev>
References: <370717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370717#issuecomment-2571549641
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, nodejs 20.x -> 22.x broke the seccomp filters of the service.
"fixed" in https://github.com/NixOS/nixpkgs/pull/371085 ; to wait for tests to run.
