From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: single-instance not properly working
Date: Sat, 23 Dec 2023 13:56:46 +0000
Message-ID: <276031.c1868299669@nixpkgs.nixlore.dev>
In-Reply-To: <276031@nixpkgs.nixlore.dev>
References: <276031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276031#issuecomment-1868299669
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try digging deeper into logs and see if you can find anything. I also like to wrap shortcut programs in `systemd-cat` to redirect their stdout to the journal. That may be helpful in seeing what’s happening when you hit the key a second time. 

I’m going to close for now. If you find more context please don’t hesitate to add and reopen if it would help.
