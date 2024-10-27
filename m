From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: init vm test
Date: Sun, 27 Oct 2024 23:05:42 +0000
Message-ID: <350507.c2440209831@nixpkgs.nixlore.dev>
In-Reply-To: <350507@nixpkgs.nixlore.dev>
References: <350507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350507#issuecomment-2440209831
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to add `passthru.tests = { inherit (nixosTests) auto-cpufreq; }` to `pkgs.auto-cpufreq`.

@NiklasGollenstede https://github.com/NixOS/nixpkgs/pull/350511 is moving `auto-cpufreq` to `by-name` Ill wait until either this PR or  https://github.com/NixOS/nixpkgs/pull/350511 is merged then include the `passthru.tests` in a follow up PR.
