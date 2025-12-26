From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 26 Dec 2025 19:14:41 +0000
Message-ID: <332296.c3693259011@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3693259011
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adressed review comments:
- Added systemd hardening (unfortunately we can't use a user because upstream hardcoded /run/openthread-*.sock which requires root perms)
- Added a warning when the web ui is enabled and the rest port is changed to a non-default value.
- Rebased over a recent master,
- Moved the changelog entry to 26.05

I've been running the hardened version for about 2 weeks without issues so far.
