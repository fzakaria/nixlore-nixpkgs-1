From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 122.0.6261.69-1 -> 122.0.6261.94-1
Date: Thu, 29 Feb 2024 18:52:57 +0000
Message-ID: <292306.c1971762398@nixpkgs.nixlore.dev>
In-Reply-To: <292306@nixpkgs.nixlore.dev>
References: <292306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292306#issuecomment-1971762398
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292306` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

---

~~~bash
# git describe --abbrev=40
24.05-pre-38584-g9d64752753ec04998437b1a3ca57d27b66c47891
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/5977m34yzrba0xy6bpd0a92dqh5hr2hh-vm-test-run-chromium-ungoogled
~~~
