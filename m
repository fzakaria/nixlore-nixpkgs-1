From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3status-rust: make notmuch optional
Date: Wed, 05 Mar 2025 15:40:25 +0000
Message-ID: <387062.c2701323525@nixpkgs.nixlore.dev>
In-Reply-To: <387062@nixpkgs.nixlore.dev>
References: <387062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387062#issuecomment-2701323525
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol before #386738 got merged, every package that were relying on notmuch failed to build. This patch make it possible to disable notmuch support for people who don't use it or want to override neomutt attrs to make it build anyways even if notmuch doesn't build again.

@mhutter beat me
