From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: 9.1.120 -> 9.2.87
Date: Fri, 27 Jun 2025 17:51:15 +0000
Message-ID: <417178.c3013927924@nixpkgs.nixlore.dev>
In-Reply-To: <417178@nixpkgs.nixlore.dev>
References: <417178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417178#issuecomment-3013927924
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg says aarch64-linux breaks.

Huh, interesting - I took a look at a couple of previous version bumps and couldn't find any where that particular pipeline was actually run (e.g. this one - https://github.com/NixOS/nixpkgs/pull/371428/checks?check_run_id=35650899281 - has technically succeeded, but not really); maybe the test was always failing on aarch64?

Anyway, do you know how we can rerun the check? I'd first like to make sure it's not just a flaky test.
