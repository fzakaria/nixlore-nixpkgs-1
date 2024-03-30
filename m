From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aperture: 0.2-beta -> 0.3-beta
Date: Sat, 30 Mar 2024 00:16:55 +0000
Message-ID: <299832.c2027839010@nixpkgs.nixlore.dev>
In-Reply-To: <299832@nixpkgs.nixlore.dev>
References: <299832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299832#issuecomment-2027839010
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fixed one part of CI - but you need to fix the commit message in which you're performing the update, not just the PR title. You can rewrite the history and force push this PR to get this fixed.

The commit message is important for triggering the right builds with ofborg.
