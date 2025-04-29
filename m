From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sentry-sdk_2: disable more flaky tests
Date: Tue, 29 Apr 2025 00:54:00 +0000
Message-ID: <399947.c2837144609@nixpkgs.nixlore.dev>
In-Reply-To: <399947@nixpkgs.nixlore.dev>
References: <399947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399947#issuecomment-2837144609
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the limit for the test case is 1s, and for me it failed because it took 1.2s. Looks like another candidate for disablement.
