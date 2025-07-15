From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Tue, 15 Jul 2025 20:05:56 +0000
Message-ID: <416840.c3075350004@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#issuecomment-3075350004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know of any other module that uses `null` as the default for all of its settings in order to let upstream set the default.
Given the better visibility of defaults and the extremely infrequent changes we'll have to make to these defaults, I still prefer setting them explicitly.
Please add me as a module maintainer. I'm also a package maintainer for postfix and will read the release notes for every update.
We could even add a comment to the package expression reminding people to update defaults.
