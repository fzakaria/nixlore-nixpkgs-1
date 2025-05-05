From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] workflows/no-channel: run again when base changed
Date: Mon, 05 May 2025 19:59:27 +0000
Message-ID: <404464.c2852192553@nixpkgs.nixlore.dev>
In-Reply-To: <404464@nixpkgs.nixlore.dev>
References: <404464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404464#issuecomment-2852192553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that test was stupid, because it would take the release-24.11 branch's state to (not) run the job. Thus, this just *confirms* the problem, the "No channel PR" is still there. Will test in a different PR against master for the difference.
