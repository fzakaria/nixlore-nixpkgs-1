From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: unstable-2023-04-29 -> 0.11.8
Date: Sun, 11 Feb 2024 01:30:24 +0000
Message-ID: <282462.c1937384624@nixpkgs.nixlore.dev>
In-Reply-To: <282462@nixpkgs.nixlore.dev>
References: <282462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282462#issuecomment-1937384624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted and reapplied onto staging in 981bcab43c1d401d83edf22ec4107b0fd76d060d.

This caused too many rebuilds for master.
