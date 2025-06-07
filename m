From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 07 Jun 2025 15:16:39 +0000
Message-ID: <332296.c2952642895@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2952642895
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing a bit of housekeeping:

- Upgrade upstream version to unstable-2025-05-30 (let me know if I should squash this).
- Got rid of the patches since [most of them have been upstreamed](https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2563813840) or aren't necessary 
- Moved the release notes entry to 25.11
- Removed the bogus ipv6 forward sysctl
- Changed the systemd requires/after to network-online.target instead of dbus.socket (dbus isn't currently activated anyways)

I've been running this version for about a week with no issues so far.
