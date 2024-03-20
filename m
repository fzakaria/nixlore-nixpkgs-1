From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-with-extensions has a package collision
Date: Wed, 20 Mar 2024 21:37:29 +0000
Message-ID: <297539.c2010684022@nixpkgs.nixlore.dev>
In-Reply-To: <297539@nixpkgs.nixlore.dev>
References: <297539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297539#issuecomment-2010684022
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has nothing to do with my commit, which has 0 rebuilds (see #233976).

For the error log, I wonder why there are `-aarch64-unknown-linux-gnu` suffixes on an `x86_64-linux` system. I'm not a `deploy-rs` user, but it's possible that there are exotic configurations there that don't work.
