From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Tue, 31 Dec 2024 15:30:22 +0000
Message-ID: <369694.c2566537865@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2566537865
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this bit Felix (@Stunkymonkey)! Many of the lines changed in this patch were introduced to fix https://github.com/NixOS/nixpkgs/issues/301014.

- https://github.com/NixOS/nixpkgs/pull/307564
- https://github.com/NixOS/nixpkgs/pull/307936 (this is where I went mildly insane trying to understand what the hell was happening -- and gave up.)
- https://github.com/NixOS/nixpkgs/pull/325614

The bug explanation makes it now make a _little_ more sense, but it's still crazy to me that it both has this symptom and is so action-at-a-distance.
