From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Wed, 27 Dec 2023 00:37:12 +0000
Message-ID: <276846.c1869843444@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-1869843444
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we could do each separately behind an optionalString guard.

That doesn't really sound like much of a solution... but are these actually ever accessed at runtime?
