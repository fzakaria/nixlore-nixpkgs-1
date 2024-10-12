From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr does not include completions
Date: Sat, 12 Oct 2024 22:07:09 +0000
Message-ID: <348110.c2408712920@nixpkgs.nixlore.dev>
In-Reply-To: <348110@nixpkgs.nixlore.dev>
References: <348110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348110#issuecomment-2408712920
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also since you are installing the package through the home-manager module, how did the module fail to pick up the completions directory? Because home-manager does not follow the package structure that I have defined in the `installPhase`, but it does its own thing.
