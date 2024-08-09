From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Fri, 09 Aug 2024 17:13:33 +0000
Message-ID: <331315.c2278389744@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#issuecomment-2278389744
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no strong opinion about adding new attributes.
> I'm willing to use `pythonRelaxDeps` for convenience if there are no significant side effects.

I'm in favor of the separation. It's cleaner, easier to understand and document, and might afford maintainers to navigate more packaging edge cases
