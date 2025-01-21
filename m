From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Include all NixOS systemd tests in the package's test output
Date: Tue, 21 Jan 2025 14:45:13 +0000
Message-ID: <375480.r2564834259@nixpkgs.nixlore.dev>
In-Reply-To: <375480@nixpkgs.nixlore.dev>
References: <375480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375480#pullrequestreview-2564834259
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to make a function which accepts a prefix and a attrset (like `systemd-boot`), so that we can flatten `nix-build -A nixosTests.systemd-boot.basic` as `tests.systemd-boot-basic`.

A bunch of these are hiding tests inside of themselves.
