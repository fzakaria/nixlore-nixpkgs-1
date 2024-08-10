From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Sat, 10 Aug 2024 16:51:45 +0000
Message-ID: <332695.c2282208013@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2282208013
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that we'll gonna have a big risk getting a lot of garbage code. We still have human code review processes in place, we didn't have such a linter for a large part of nixpkgs lifetime, and it's always possible to lint (new) code manually. So yes, I'm in favor of disabling the check until it's more user-friendly (and don't see why we need to wait a week).

As written in the initial description, I do welcome the linting efforts, I just want to make sure it's not [more toil for contributors than necessary](https://github.com/NixOS/nix-constitutional-assembly/blob/main/announcements/2024-08-01-values.md#automation-over-process-and-toil), and having a documented CLI rather than requiring a full-blown integrated editor setup is one of these points.

Let's temporarily disable this check, and bring it back while documenting it and making it easily accessible for contributors.
