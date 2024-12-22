From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 24.11]: nickel: 1.8.0 -> 1.9.1
Date: Sun, 22 Dec 2024 13:19:55 +0000
Message-ID: <367328.c2558454786@nixpkgs.nixlore.dev>
In-Reply-To: <367328@nixpkgs.nixlore.dev>
References: <367328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367328#issuecomment-2558454786
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's still work in progress. Not sure how can I join the messages because each message comes from a different worker.

Maybe you can dynamically start the different workers as nix remote builders and then run nixpkgs-review once with those remote builders set up?

Then nixpkgs-review would report exactly once.
