From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Mon, 17 Mar 2025 19:42:16 +0000
Message-ID: <385402.c2730651716@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2730651716
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I've just rebuilt `git.passthru.tests.buildbot-integration` with my commits rebased to the tip of the staging branch, and that builds for me. I don't know if you hit an intermittent build failure or just got unlucky with that test being temporarily broken on the tip of staging.
