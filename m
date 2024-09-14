From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 14 Sep 2024 03:51:29 +0000
Message-ID: <341717.c2350818191@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2350818191
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've created two PRs today to update the descriptions and remove it from the minimal profile where it doesn't really belong but I would like to keep it.

This option is causing quite a bit of avoidable problems, and rarely what people actually want. @mjm provided solid reasoning as to why it would possibly be better to remove.

I'm personally not sure it's a good idea to just not answer with solid reasoning on why it should stay. If that would become standard then within no time nixpkgs would become a big mess and minefield with personal preferences.
