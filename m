From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/nixpkgs-vet: 0.1.2 -> 0.1.4
Date: Tue, 03 Sep 2024 20:29:27 +0000
Message-ID: <339119.c2327379933@nixpkgs.nixlore.dev>
In-Reply-To: <339119@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119#issuecomment-2327379933
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ohh, we should totally move `pkgs/test/nixpkgs-vet` to `ci/nixpkgs-vet` actually. It really doesn't fit in `pkgs/test`, but `ci` didn't exist back then. Might be best to do it in this PR so we don't have to do this keeping-around-some-old-files dance multiple times

I don't see any reason to make a new symlink in `maintainers/scripts` in this case; running `ci/nixpkgs-vet.sh` is extremely self-documenting.
