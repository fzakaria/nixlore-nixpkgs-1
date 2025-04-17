From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Thu, 17 Apr 2025 02:17:39 +0000
Message-ID: <399084.c2811559146@nixpkgs.nixlore.dev>
In-Reply-To: <399084@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#issuecomment-2811559146
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to know if any other program should be added to PATH.
Looking at the codebase, it seems like these commands are used:
- rsync
- git
- docker
- bash,rm,cp,id,...

I think adding rsync (and maybe git) is good. I don't think docker should be added because it requires a daemon. It should be safe to assume that bash and other utilities are already in the system.

Is there a specific rule for what commands should be added to the wrapper?
