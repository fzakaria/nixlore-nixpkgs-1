From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: properly install Python type-stubs
Date: Fri, 27 Sep 2024 22:07:44 +0000
Message-ID: <317546.c2380184480@nixpkgs.nixlore.dev>
In-Reply-To: <317546@nixpkgs.nixlore.dev>
References: <317546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317546#issuecomment-2380184480
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase on the latest? I refactored the expression in https://github.com/NixOS/nixpkgs/pull/339619.

Per those changes, would you also use the `cmake*` family of functions to format the flags passed to CMake?
