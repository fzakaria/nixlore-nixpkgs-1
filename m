From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pytest-mock
Date: Sun, 31 Dec 2023 21:55:44 +0000
Message-ID: <277591.c1873043556@nixpkgs.nixlore.dev>
In-Reply-To: <277591@nixpkgs.nixlore.dev>
References: <277591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277591#issuecomment-1873043556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I tell whether a package in master is "stable"?

According to the docs, Python packages are supported for 3.10 and 3.11. Once #275620 is merged it will be 3.11 and 3.12.
EDIT: Actually I can't find that information in the docs right now. @mweinelt We should probably add it.
