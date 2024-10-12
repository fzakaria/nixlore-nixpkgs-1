From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr does not include completions
Date: Sat, 12 Oct 2024 21:48:00 +0000
Message-ID: <348110.c2408708948@nixpkgs.nixlore.dev>
In-Reply-To: <348110@nixpkgs.nixlore.dev>
References: <348110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348110#issuecomment-2408708948
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, since using the abbr commands it will try to modify your user_abbreviation file and when you try to create that file through nix it becomes an impossible feat. Hence adding the `completions/_abbr` is redundant. But then I forgot some people don't like to nixify everything.
