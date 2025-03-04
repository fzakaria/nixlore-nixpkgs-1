From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3status-rust: make notmuch optional
Date: Tue, 04 Mar 2025 21:58:31 +0000
Message-ID: <387062.c2699039376@nixpkgs.nixlore.dev>
In-Reply-To: <387062@nixpkgs.nixlore.dev>
References: <387062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387062#issuecomment-2699039376
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol as I said in the other PR, no it doesn't disable it by default because I didn't want to break the current behavior, but I want to make it possible for people to override the attribute and disable it if needed.

Otherwise, a lot of people who use notmuch will upgrade and get their mail setup broken without any notice, that wouldn't make sense.
