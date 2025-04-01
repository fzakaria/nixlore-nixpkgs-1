From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 01 Apr 2025 15:07:15 +0000
Message-ID: <395169.c2769691697@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2769691697
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround is to use `(emacs.override { withNativeCompilation = false; })` instead.

On Emacs 30.1, native compilation is now enabled by default, whereas in previous versions  it had to be enabled manually (`./configure --with-native-compilation`). I wonder if this could be a factor.

Can anyone confirm that native compilation was working on the macOS port? (at least before macOS 15.4)?
