From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enableAllTerminfo: re-add unbroken contour
Date: Wed, 27 Nov 2024 12:56:33 +0000
Message-ID: <359542.c2503812083@nixpkgs.nixlore.dev>
In-Reply-To: <359542@nixpkgs.nixlore.dev>
References: <359542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359542#issuecomment-2503812083
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe, currently this discrepancy breaks the test for enableAllTerminfo

`nixos/tests/all-terminfo.nix`? seems to work fine for me...

...but would be worth adding this as a passthru test of contour...
