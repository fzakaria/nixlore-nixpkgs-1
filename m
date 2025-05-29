From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6-unstable-2018-01-17
Date: Thu, 29 May 2025 22:41:11 +0000
Message-ID: <412148.c2920741244@nixpkgs.nixlore.dev>
In-Reply-To: <412148@nixpkgs.nixlore.dev>
References: <412148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412148#issuecomment-2920741244
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the hesitancy. Unfortunately there aren't really many other options for R/W interaction with HFS volumes (the kernel module is read-only), and as such hfsutils is still the de facto standard for interfacing with these old filesystems (working with emulation images, data archival, etc) and is in other package managers like apt and homebrew despite being unmaintained for this reason.

If it doesn't make sense in nixpkgs I'll just keep it in a separate flake, but I imagine others might find its inclusion helpful. HFS is not a moving target, as Apple's use / development of it ended decades ago now.
