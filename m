From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Mon, 25 Mar 2024 13:07:33 +0000
Message-ID: <296454.r1957712466@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#pullrequestreview-1957712466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It LGTM now.

What could be improved in the future:

1. Don't use `sha256`, use `hash` instead
2. I wonder how we should keep backward compatibility. Since the executable name has changed, it is currently broken. Don't you think we should add an entry in aliases to let people know about that name change?
