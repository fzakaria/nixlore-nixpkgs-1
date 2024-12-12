From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nexusmods-app: fix passthru tests
Date: Thu, 12 Dec 2024 10:19:44 +0000
Message-ID: <363950.c2538467526@nixpkgs.nixlore.dev>
In-Reply-To: <363950@nixpkgs.nixlore.dev>
References: <363950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363950#issuecomment-2538467526
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like both attempts failed, although on different tests...

- [OfBorg / nexusmods-app, nexusmods-app.passthru.tests on x86_64-linux](https://github.com/NixOS/nixpkgs/pull/363950/checks?check_run_id=34252516764)
- [OfBorg / nexusmods-app.tests on x86_64-linux](https://github.com/NixOS/nixpkgs/pull/363950/checks?check_run_id=34202831553)

This looks like the inconsistent/flaky test behavior we were discussing before.
