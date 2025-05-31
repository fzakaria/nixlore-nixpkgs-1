From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: replace API calls from bash with github-script
Date: Sat, 31 May 2025 13:46:11 +0000
Message-ID: <412659.rc2117868711@nixpkgs.nixlore.dev>
In-Reply-To: <412659.rc2117830811@nixpkgs.nixlore.dev>
References: <412659@nixpkgs.nixlore.dev> <412659.rc2117830811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659#discussion_r2117868711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml

> As a matter of dependency reduction (low priority) having almost all the GitHub machinations go through one GitHub-authored script mechanism strikes me as a good thing.

Yes, I have thought about that as well, but pushed it out to the future for now.

> I wonder if `actions/github-script` could obviate [`korthout/backport-action`](https://github.com/korthout/backport-action), shown here in this file above the changed area.

Ah lower-hanging fruit would be "Comment on failure" in `periodic-merge.yml`, which seems to be purely a simple API request.
