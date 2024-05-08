From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: replace libbeidpkcs11.so with opensc-pkcs11.so library
Date: Wed, 08 May 2024 11:41:52 +0000
Message-ID: <309085.c2100386934@nixpkgs.nixlore.dev>
In-Reply-To: <309085@nixpkgs.nixlore.dev>
References: <309085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309085#issuecomment-2100386934
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to squash and merge the 2 commits, but I do not think I have enough access rights to perform that action here on Github.

I think this is just a GitHub UI thing. You can use a local GUI program or the Git CLI to start a rebase and squash the commits and then force push them, which would update the PR automatically and run the tests again.

As well please take a look at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions so you can properly name your commits
