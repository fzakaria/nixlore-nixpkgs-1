From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Thu, 03 Apr 2025 04:34:55 +0000
Message-ID: <395169.c2774469344@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2774469344
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome job, @jimeh!

So, can you please clarify this?:
Does your tweaked Emacs build have a functional native compilation behavior? (I'm worried that the multiple rpaths are somehow essential for the native compilation mechanism, specially when it builds native code during runtime and swaps to it on the fly, but maybe (most likely) I'm not understanding it right).

Thanks again!!!
