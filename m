From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr does not include completions
Date: Sat, 12 Oct 2024 21:45:19 +0000
Message-ID: <348110.c2408708281@nixpkgs.nixlore.dev>
In-Reply-To: <348110@nixpkgs.nixlore.dev>
References: <348110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348110#issuecomment-2408708281
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mistook your intention with the word "completion" as in completion of abbreviations. The reason why I did not include that bit was because I'd assumed people would want to nixify their abbreviations (mistake) and therefore that file won't be overwritten.

Guess I can make a PR to update the package to include it.
