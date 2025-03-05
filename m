From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg: remove unicode arrow
Date: Wed, 05 Mar 2025 14:21:19 +0000
Message-ID: <387148.c2701087113@nixpkgs.nixlore.dev>
In-Reply-To: <387148@nixpkgs.nixlore.dev>
References: <387148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387148#issuecomment-2701087113
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no obligation to use it whatsoever. i see no reason to relitigate this requirement when committers (e.g. @jtojnar) have been using the alternate form since long before it was added to the docs. Don't we have anything better to do?

> instead of an unicode character that may not be rendered in certain setups.

You have to try pretty hard to end up with a setup broken enough that it can't render an arrow character in 2025. If we go down the route of insisting that plain text means 1960s ASCII then we had better also tell contributors to change their name, because there are lots of accent characters in Git author metadata already (and authors are probably even more common to search for than version bumps).
