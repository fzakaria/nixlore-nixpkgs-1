From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radio-cli: init at 2.3.1
Date: Sun, 01 Sep 2024 14:53:02 +0000
Message-ID: <330817.c2323377066@nixpkgs.nixlore.dev>
In-Reply-To: <330817@nixpkgs.nixlore.dev>
References: <330817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330817#issuecomment-2323377066
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> > Select a station to play: lofi
> Playing lofi
> Info: press 'q' to stop playing this station
> thread 'main' panicked at src/main.rs:183:10:
> Failed to execute mpv. Is it installed?: Os { code: 2, kind: NotFound, message: "No such file or directory" }
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> Maybe add a dependency on `mpv`?

Gonna add it later

EDIT: @marcusramberg Done! It should be good to go now
