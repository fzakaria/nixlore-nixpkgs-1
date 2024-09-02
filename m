From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 18:23:00 +0000
Message-ID: <338703.c2325179478@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2325179478
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just reiterating that you definitely shouldn’t be using a frozen tag rather than an active release channel (maybe the result of writing `github:NixOS/nixpkgs/24.05` rather than `github:NixOS/nixpkgs/nixos-24.05` in a flake? Kind of a footgun…).

I am on nixos-24.05 see here: https://github.com/fzakaria/nix-home/blob/master/flake.nix#L8
```
  inputs = {
    # Nixpkgs
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
```

Seems like we are at an impasse for ideological reasons.
I like to stay on a release channel because I've been bitten too often from unstable and I'd like a consistent daily driver.

I will be applying the `commandLineArgs` to my own overlay however I do continue to think this contribution is worthwhile to all using google-chrome.

I'll close the PR.
