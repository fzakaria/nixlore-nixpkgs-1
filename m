From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asteroid-filterbanks: fix build
Date: Thu, 28 Nov 2024 20:09:07 +0000
Message-ID: <359359.c2506714378@nixpkgs.nixlore.dev>
In-Reply-To: <359359@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359#issuecomment-2506714378
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I don't see how this change fixes anything beyond disabling the tests.

It's supposed to disable the tests.  This package was broken recently because of the newly propagated test hook.  As far as I can tell it was never meant to use `pytestCheckHook`.

Enabling the tests and fixing them is certainly a good idea, but that's beyond what I was trying to do here.  I was just trying to fix a build regression.
