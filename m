From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 2.0.0 -> 2.1.4
Date: Mon, 25 Nov 2024 16:42:10 +0000
Message-ID: <356221.c2498518237@nixpkgs.nixlore.dev>
In-Reply-To: <356221@nixpkgs.nixlore.dev>
References: <356221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356221#issuecomment-2498518237
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but in my opinion, this should be split into multiple commits: one commit for the package update, one for package reformatting, one for the update script refactoring, one for the module changes and one for the test changes.

I've thought about this, and I would like to keep it as one commit as otherwise we have one commit (package update) where the tests fail. This isn't that great when it comes to bisecting things.
