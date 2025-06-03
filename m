From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 22:44:25 +0000
Message-ID: <395169.c2937537712@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2937537712
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. And you're right @emilazy, I set `dummy = "foo";` in libarchive _without_ the `ld64` patch, and got the same error. I just forgot that fact amidst all the other changes I've tried recently. The patch looks good, in other words. I'll stop taking up more space in this channel with the libarchive discussion.
