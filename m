From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.8 -> 256.9
Date: Thu, 12 Dec 2024 19:43:03 +0000
Message-ID: <361862.r2500629012@nixpkgs.nixlore.dev>
In-Reply-To: <361862@nixpkgs.nixlore.dev>
References: <361862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361862#pullrequestreview-2500629012
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The following tests don't eval on master:

1. `nixosTests.systemd-initrd-bridge`
2. `nixosTests.systemd-repart.create-root`

The following tests are failing on master for me:

1. `nixosTests.systemd-initrd-vconsole` (hangs with 100% CPU use)
2. `nixosTests.systemd-journal-gateway` (fails with error about the service not starting)

The rest of the tests pass. ✅

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
