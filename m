From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit-extras: init at 0.2.0
Date: Sat, 21 Dec 2024 15:41:31 +0000
Message-ID: <367067.c2558155067@nixpkgs.nixlore.dev>
In-Reply-To: <367067@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067#issuecomment-2558155067
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep I'll merge them after the checks complete. Thanks! Off topic: How exactly am I supposed to run `nixpkgs-review`? I tried running from commandline but it just gets stuck

`nixpkgs-review pr 367067 --post-result` if you have the package installed. Otherwise, `nix run nixpkgs#nixpkgs-review pr 367067 --post-result`. Needs to be run from within a nixpkgs directory. Eval takes the longest of the review, but I'm using the latest from upstream that includes using the eval results from github actions so it's instant, but I need to wait until those eval checks finish before running it.
