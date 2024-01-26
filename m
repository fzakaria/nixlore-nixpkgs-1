From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable compiler runtime-test for cmake when cross-compiling to None platform.
Date: Fri, 26 Jan 2024 09:36:57 +0000
Message-ID: <283623.c1911749662@nixpkgs.nixlore.dev>
In-Reply-To: <283623@nixpkgs.nixlore.dev>
References: <283623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283623#issuecomment-1911749662
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easy way to test this is to try to cross compile a simple CMake-based header only library like magic-enum or similar using pkgsCross.arm-embedded.magic-enum.
