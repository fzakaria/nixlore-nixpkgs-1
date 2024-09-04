From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {SDL1, SDL_compat}: migrate to by-name
Date: Wed, 04 Sep 2024 20:53:45 +0000
Message-ID: <339311.c2330026665@nixpkgs.nixlore.dev>
In-Reply-To: <339311@nixpkgs.nixlore.dev>
References: <339311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339311#issuecomment-2330026665
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! Why giving `name` s for the patches caused mass rebuilds?

`nix-diff` will tell you. That being said, it's not so bad to target staging and call it a day if you like the change you've made in the PR.
