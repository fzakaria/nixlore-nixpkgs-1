From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Wed, 16 Jul 2025 05:13:00 +0000
Message-ID: <395169.c3076776008@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3076776008
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details on what happened to me [here](https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2209179910), but the TL;DR is that I had some poisoned libgccjit in my store, and things started working when I removed it and got a new one from hydra.  So, this situation remains spooky.
