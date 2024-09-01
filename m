From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Sun, 01 Sep 2024 00:33:32 +0000
Message-ID: <338675.c2323088807@nixpkgs.nixlore.dev>
In-Reply-To: <338675@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#issuecomment-2323088807
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's discouraged to send a PR _just_ to move a package to by-name since that will be done automatically, though you're welcome to do it if you're fixing other stuff in the package as well (I see for example description has some issues, we can switch to SRI hash, formatting could be updated, ...)
