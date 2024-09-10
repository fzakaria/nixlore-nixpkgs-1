From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpPackages.psysh
Date: Tue, 10 Sep 2024 14:13:30 +0000
Message-ID: <337952.c2340949109@nixpkgs.nixlore.dev>
In-Reply-To: <337952@nixpkgs.nixlore.dev>
References: <337952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337952#issuecomment-2340949109
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's related to use of a new builder introduced in https://github.com/NixOS/nixpkgs/pull/308059. Similar to https://github.com/NixOS/nixpkgs/pull/336145. There is an edge case in composer autoloader logic leading to slightly different file order. Here is some discussion https://github.com/composer/composer/pull/12090 but it's not a proper solution yet.

I hope to spend some time later this week to dig deeper into composer internals.
