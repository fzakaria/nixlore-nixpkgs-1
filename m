From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependabot-cli: 1.41.0 -> 1.57.0, pin image dependencies
Date: Fri, 01 Nov 2024 16:11:09 +0000
Message-ID: <352866.c2452142605@nixpkgs.nixlore.dev>
In-Reply-To: <352866@nixpkgs.nixlore.dev>
References: <352866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352866#issuecomment-2452142605
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philiptaron Since dependabot requires the docker daemon to run anyways, I think it's fine to not include it, especially also to avoid extra closure size.

You got the green check.

I think I would have made this be a passthru, separate derivation with the extra dependency, but you do you.
