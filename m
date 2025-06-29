From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Sun, 29 Jun 2025 22:53:29 +0000
Message-ID: <418473.c3017234582@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3017234582
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can other people try these two commits of nixpkgs
good commit 273c68f65fa1f1af38075f73a2a10cdbe101c693: terraform-providers.pagerduty: 3.25.2 -> 3.26.0
bad commit 8b63e9d7a153eb8d5d4b59e152ff989ffa3cd1a3: libunwind: 1.8.1 -> 1.8.2 (#410467)
on my computer the good commit wont crash and the bad one will, i think that this is where this bug was introduced
