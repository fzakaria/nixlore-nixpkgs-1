From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix tests in darwin sandbox
Date: Thu, 24 Apr 2025 17:39:40 +0000
Message-ID: <401214.c2828376372@nixpkgs.nixlore.dev>
In-Reply-To: <401214@nixpkgs.nixlore.dev>
References: <401214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401214#issuecomment-2828376372
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak Please don't do that. I did not have time to answer your question till now: generally, we don't conditionalize on that.

I checked other packages and most of them use the conditional. If we want to have it removed there is nothing easier then sending another PR.

> ...seriously, you didn't have to merge this. I wanted to make sure that @n8henrie's issue wasn't an issue on their end.

I tried to build on my end with sandbox and it went fine this time. Feel free to investigate further and open another PR if needed.
