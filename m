From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-jpls: fix pypaBuildFlags
Date: Tue, 29 Oct 2024 16:22:14 +0000
Message-ID: <352042.c2444763049@nixpkgs.nixlore.dev>
In-Reply-To: <352042@nixpkgs.nixlore.dev>
References: <352042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352042#issuecomment-2444763049
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note that despite this warning the `--preset=sysdeps` is actually being used somehow; removing it causes CMake to try to pull in dependencies via Conan instead of system libs, which of course fails in the sandbox.)
