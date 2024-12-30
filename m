From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] signal-desktop: 7.33.0 -> 7.36.0, signal-desktop(aarch64-linux): 7.33.0 -> 7.36.0
Date: Mon, 30 Dec 2024 17:10:57 +0000
Message-ID: <369251.c2565728045@nixpkgs.nixlore.dev>
In-Reply-To: <369251@nixpkgs.nixlore.dev>
References: <369251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369251#issuecomment-2565728045
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually running the tests with `nix build -f . nixosTests.signal-desktop.driverInteractive` shows signal-desktop starts fine. I suspect a flaky test, which has happened on 24.05 before.
