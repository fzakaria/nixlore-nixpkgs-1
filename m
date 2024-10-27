From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: init vm test
Date: Sun, 27 Oct 2024 16:31:17 +0000
Message-ID: <350507.c2440089234@nixpkgs.nixlore.dev>
In-Reply-To: <350507@nixpkgs.nixlore.dev>
References: <350507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350507#issuecomment-2440089234
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! That actually triggered the test to be executed :)

---

You might want to add `passthru.tests = { inherit (nixosTests) auto-cpufreq; }` to `pkgs.auto-cpufreq`.

Other than that, (as you said) the test is basic, but is probably better than nothing.
