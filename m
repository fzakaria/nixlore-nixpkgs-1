From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] nushell: 0.104.0 -> 0.105.1
Date: Fri, 27 Jun 2025 19:54:24 +0000
Message-ID: <419902.c3014217727@nixpkgs.nixlore.dev>
In-Reply-To: <419902@nixpkgs.nixlore.dev>
References: <419902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419902#issuecomment-3014217727
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.105.0 has [breaking changes](https://www.nushell.sh/blog/2025-06-10-nushell_0_105_0.html#breaking-changes-toc). With a scripting language like this, I think it's better not to backport, so that scripts written in nu keep working on 25.05.
