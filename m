From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.1 -> 8.0.2
Date: Fri, 17 Jan 2025 18:27:05 +0000
Message-ID: <374481.c2598955372@nixpkgs.nixlore.dev>
In-Reply-To: <374481@nixpkgs.nixlore.dev>
References: <374481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374481#issuecomment-2598955372
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's okay. Starting a build for this PR took less than a minute (thanks to my custom Telegram [bot](https://github.com/FliegendeWurst/nixpkgs-pr-build-bot) doing all the hard work).

Now, the log says `Timeout waiting for blocked clients` towards the end.
I would guess your machine is fast enough to complete the test without hitting the timeout, while it may often fail on slower devices.

In such cases we usually bump the timeout, or just disable the test.
