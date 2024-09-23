From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mise shell autocompletion fails
Date: Mon, 23 Sep 2024 10:46:49 +0000
Message-ID: <343832.c2367854547@nixpkgs.nixlore.dev>
In-Reply-To: <343832@nixpkgs.nixlore.dev>
References: <343832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343832#issuecomment-2367854547
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go with the third. I can't see any benefit in getting people to jump through hoops to get the behaviour expected by default in tools.
If there are some benefits to not including it, you could also make it opt-out with an option.

If you add a wrapper on `mise` it doesn't have to be in the general path either, just for that tool.
