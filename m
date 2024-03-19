From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Tue, 19 Mar 2024 10:22:44 +0000
Message-ID: <296939.c2006711573@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-2006711573
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A grep followed by manual pruning. (I also tried `nixpkgs-review`, but the grep quickly brought up some it missed.) If an expression looked like it was downloading a Git repo rather than a `.deb`, I omitted it. So it's definitely possible that I made a mistake.
