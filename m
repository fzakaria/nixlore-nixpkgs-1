From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils (shred test failure on bcachefs)
Date: Sat, 27 Apr 2024 02:01:02 +0000
Message-ID: <306760.c2080317009@nixpkgs.nixlore.dev>
In-Reply-To: <306760@nixpkgs.nixlore.dev>
References: <306760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306760#issuecomment-2080317009
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite obviously an issue of upstream bcachefs and/or coreutils.

Nothing we can do about that on the Nixpkgs side; we won't disable a test that passes on stable filesystems for a new experimental filesystem that is expected to break in ways like this.
