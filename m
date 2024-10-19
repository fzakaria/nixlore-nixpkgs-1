From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sat, 19 Oct 2024 08:24:40 +0000
Message-ID: <341963.r2379285321@nixpkgs.nixlore.dev>
In-Reply-To: <341963@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#pullrequestreview-2379285321
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi!

The diff LGTM, except a few nits.

The PR must contain 2 commits ad minima:
 - 1 commit to add the package: `linkding: init at 1.36.0`
 - 1 commit to add the NixOS service: `nixos/linkding: init` (please verify in the contributor guide documentation how to format commit log messages correctly, I may be wrong here)
 
Since you're adding a new NixOS service, a release note entry must be added too.
