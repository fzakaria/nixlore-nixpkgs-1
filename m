From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Add as passthru.tests to critical dependencies
Date: Mon, 06 May 2024 17:52:25 +0000
Message-ID: <309548.c2096597523@nixpkgs.nixlore.dev>
In-Reply-To: <309548@nixpkgs.nixlore.dev>
References: <309548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309548#issuecomment-2096597523
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not yet sure what exactly is going on, but infinite recursion reported by ofBorg looks related to the change.

Yes, I made a mistake in the matplotlib package, and put sage in `passthru.config.tests` instead of `passthru.tests`, so it created a cyclic dependency.....
