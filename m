From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: purge minor versions, add autoupdate, and fix audio
Date: Sat, 05 Apr 2025 17:32:07 +0000
Message-ID: <356659.c2781007562@nixpkgs.nixlore.dev>
In-Reply-To: <356659@nixpkgs.nixlore.dev>
References: <356659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356659#issuecomment-2781007562
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. It's mostly due to us historically just packaging them all, since you can't go backwards in version:

https://dwarffortresswiki.org/index.php/Save_compatibility

> Save compatibility is usually broken when a new major version is released, such as 50.01 or 0.40.01.

We could filter it down to major versions, I think there is still a case for that especially given differences between v49 and v50/v51.

(I think the existing policy was from even before I started working on it, so I could certainly go through and prune all but the latest major version).
