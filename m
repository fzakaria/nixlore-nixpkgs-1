From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.28.0 -> 0.29.1
Date: Tue, 12 Dec 2023 19:19:48 +0000
Message-ID: <272951.r1778279148@nixpkgs.nixlore.dev>
In-Reply-To: <272951@nixpkgs.nixlore.dev>
References: <272951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272951#pullrequestreview-1778279148
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(sorry for the delay, I was waiting for ofborg tests the other day and forgot about it, I wonder if there's a way to subscribe to some specific check results?... given they're added dynamically when it's over I doubt it :/)

Anyway:
 - picosnitch failure seems unrelated at glance,  does it build before this PR?
 - the ofborg aarch64 test fails because of a failing python3.11-sphinx test which makes the derivation fail and it's a dependency of half the world; so we still have no idea if aarch64 works :shrug: (saying this because we gave up on aarch64 build timing out an libbpf upgrade a couple of weeks ago)

Anyway, change looks good and x86_64 test is happy, so probably good enough.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
