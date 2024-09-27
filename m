From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] nixos/regreet: Unclear NixOS rebuild failure wiith `regreetd` package.
Date: Fri, 27 Sep 2024 22:46:09 +0000
Message-ID: <344915.c2380244594@nixpkgs.nixlore.dev>
In-Reply-To: <344915@nixpkgs.nixlore.dev>
References: <344915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344915#issuecomment-2380244594
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to repro this issue by including that config into mine (modulo duplicate settings).

Please cut your config down to the *minimum* config that actually reproduces the issue. In that process you're likely going to find an error in your config.

I'd start by grepping your config for `cursorTheme`. If it's any more than 0 results, there's your issue.

I closed this issue because the issue you're seeing could not possibly be caused by NixOS 24.05 because the option simply does not exist in that version. Attempting to use a non-existant option is user error no matter how you look at it.
