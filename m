From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bork: init at 7.0.0
Date: Tue, 07 Nov 2023 17:02:44 +0000
Message-ID: <264473.c1799235953@nixpkgs.nixlore.dev>
In-Reply-To: <264473@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473#issuecomment-1799235953
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks!  That's what I seemed to recall... but it's still listed in [`pyproject.toml`](https://github.com/duckinator/bork/blob/main/pyproject.toml#L33)
>
> Oh wow, I really dropped the ball wrt deps. Sorry about that. I'll look into pushing a v7.0.1 soon that doesn't pull in Click for no reason, documents or removes the dependency on pip, and documents or removes the indirect dependency on Rust.

Don't worry, there's no rush: the dep being in `pyproject.toml` didn't stop me from removing it from the nix drv.
Similarly, I can add the dep on `pip` now that you confirmed it's an intended dep... though I'd like to see bork 7.0.1 build zipapps without calling it, so let me know if I can help  <3
