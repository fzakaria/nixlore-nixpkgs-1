From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Sat, 10 Aug 2024 04:13:10 +0000
Message-ID: <332586.rc1712542003@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704711140@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704711140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1712542003
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I'm gonna stick with the feedback I got from the nixpkgs maintainer at the time which was the opposite of this, but if a maintainer comes in and dictates otherwise I'll change my mind.

Tbh I kind of agree with them: it's easier, I'm an unpaid volunteer so fewer PRs = less work, it's also less work to review, there is zero rush for this to get merged so the actual value of "not having to wait" is zero. 🤷  If I'm being honest with myself: at this point if I had to create a separate PR for every little change I'd just stop contributing little changes.

(s/maintainer/committer/ but you get the idea)
