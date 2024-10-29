From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-jpls: fix pypaBuildFlags
Date: Tue, 29 Oct 2024 16:55:31 +0000
Message-ID: <352042.c2444843062@nixpkgs.nixlore.dev>
In-Reply-To: <352042@nixpkgs.nixlore.dev>
References: <352042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352042#issuecomment-2444843062
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Note that despite this warning the `--preset=sysdeps` is actually being used somehow; removing it causes CMake to try to pull in dependencies via Conan instead of system libs, which of course fails in the sandbox.)

@bcdarwin, thank you for your approval and clarification!

Just a dumb question: What are the `--config-setting` flags of "PyPA build" passing? Is it command-line arguments for executing the backend executable or an extra line to add to `pyproject.toml`? Perusing the documentation doesn't give much insight.
