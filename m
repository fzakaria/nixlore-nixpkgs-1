From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.django: 4.2.x -> 5.2.x (bugfixes)
Date: Fri, 05 Dec 2025 12:30:15 +0000
Message-ID: <396590.c3616726434@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590#issuecomment-3616726434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/mweinelt/5aacf33b50324d439e49ed644edb0b3e

I think that's it.

@fabaff badsecrets breaks, since it doesn't support django 5.x apparently, and I can't override.
