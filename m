From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 26 Apr 2025 16:41:03 +0000
Message-ID: <397036.c2832423855@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2832423855
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this pull request's branch, as well as with the alternate [`zoom-nonfhs-high_cpu_load` branch](https://github.com/Yarny0/nixpkgs/tree/zoom-nonfhs-high_cpu_load), I did

*   rebase everything onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/f771eb401a46846c1aebd20552521b233dd7e18b)
*   cherry-pick the [newest update](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2831411773)
*   build `zoom-us.tests` with success

The non-FHS variant ([`zoom-nonfhs-high_cpu_load` branch](https://github.com/Yarny0/nixpkgs/tree/zoom-nonfhs-high_cpu_load)) still generates high system load while the main window is open.  The FHS variant seems to work alright; I repeated all the tests listed in the PR text (with the exception of hearing of and speaking to other participants), and things still work as expected.
