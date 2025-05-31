From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-24.11] systemd: 256.10 -> 256.16
Date: Sat, 31 May 2025 08:07:31 +0000
Message-ID: <412578.c2924648783@nixpkgs.nixlore.dev>
In-Reply-To: <412578@nixpkgs.nixlore.dev>
References: <412578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412578#issuecomment-2924648783
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vm-test-run-systemd-journal` and `vm-test-run-systemd-journal-gateway` failed on `aarch64-linux`:
> Config file /etc/audit/auditd.conf doesn't exist, skipping
> Error - space_left(0) must be larger than admin_space_left(0)
> ...
> Test "auditd enabled" failed with error: "command `grep 'unit=systemd-journald' /var/log/audit/audit.log` failed (exit code 1)"

Broken on release-24.11 too though!
