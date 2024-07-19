From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Fri, 19 Jul 2024 02:20:52 +0000
Message-ID: <324789.r2187057226@nixpkgs.nixlore.dev>
In-Reply-To: <324789@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#pullrequestreview-2187057226
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix build --file . tests.devShellTools` and also `nix build --file . nixosTests.docker-tools-nix-shell` on `aarch64-linux` after adjusting it to build for all systems.
