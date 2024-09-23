From: "codeiimon" <codeiimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Planify Package using the wrong package version.
Date: Mon, 23 Sep 2024 11:03:59 +0000
Message-ID: <342939.c2367890109@nixpkgs.nixlore.dev>
In-Reply-To: <342939@nixpkgs.nixlore.dev>
References: <342939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342939#issuecomment-2367890109
X-GitHub-Login: codeiimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in case anyone is wondering, the issue was I just needed to update the flake lock file, which can be done with `sudo nix flake update`. Then you just rebuild your nix system.
