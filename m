From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3status-rust: make notmuch optional
Date: Tue, 04 Mar 2025 20:49:56 +0000
Message-ID: <387062.r2658958357@nixpkgs.nixlore.dev>
In-Reply-To: <387062@nixpkgs.nixlore.dev>
References: <387062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387062#pullrequestreview-2658958357
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With notmuch recently failling to build, it makes i3status-rust failling to build too.

I guess this PR is not going to fix that issue since `withNotMuch` is enabled by default. Right?

Tip for the next time: make sure to correctly separate your commits, especially when there are reformatting commits like in this PR. Without that, it makes the review much harder.
