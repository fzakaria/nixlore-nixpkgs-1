From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgbackrest: init
Date: Mon, 12 May 2025 07:18:19 +0000
Message-ID: <404384.c2871184180@nixpkgs.nixlore.dev>
In-Reply-To: <404384@nixpkgs.nixlore.dev>
References: <404384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404384#issuecomment-2871184180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still a few TODOs open, but those are for future PRs / improvements. I'll first use this a bit downstream and see how it goes. I did add a commit to disable all the options that would result in secrets leaking into the store, though. This prevent accidents and makes it easier to solve the TODOs without breaking changes later.

First steps will probably have to be upstream, to support passing secrets via files in many cases.
