From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: fetching the same repo from different places causes a different FOD, incompatible with other fetchers
Date: Wed, 09 Oct 2024 06:51:13 +0000
Message-ID: <347212.c2401474471@nixpkgs.nixlore.dev>
In-Reply-To: <347212@nixpkgs.nixlore.dev>
References: <347212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347212#issuecomment-2401474471
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What this issue is about is changing the *default* for the `name` parameter in `fetchgit`. Perhaps I should have been more explicit about that.

Thanks for the clarification! That's actually exactly what I was thinking, I just didn't know `fetchgit` actually did expose its `name` attribute.
