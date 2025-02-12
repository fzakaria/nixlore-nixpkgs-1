From: "thomasschafer" <thomasschafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Wed, 12 Feb 2025 17:36:11 +0000
Message-ID: <356310.c2654416828@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#issuecomment-2654416828
X-GitHub-Login: thomasschafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to reproduce it on one of my hosts, but I do not understand [buildRustPackage](https://ryantm.github.io/nixpkgs/languages-frameworks/rust/#running-package-tests) well enough to figure out what is going on.
> 
> I found an option to disable the failing test. I am in favor of going with this for now and opened a PR for this here: #381471

Ah brilliant, thanks so much for this! 🙌 I was going to suggest skipping the test, appreciate you putting up the PR
