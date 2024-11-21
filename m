From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Thu, 21 Nov 2024 22:05:32 +0000
Message-ID: <357681.c2492433051@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2492433051
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the names suggested so far, `fallback` is definitely my favorite. Some other ideas, that try to clarify bias:
- `prefer` (with the idea of an implicit "over" between the arguments, resulting in the sentence "Prefer A over B."
-  `try` (matching the idea of a try/catch block)

I like `prefer`, and it makes me think of an alternate idea that may be clearer as a user. Rather than taking two values as arguments, it would take a list of values, and simply return the first value that wasn't null. The order of the values would represent the preference. I think this method of interaction makes it clearer which values will be preferred. 

Don't want to bikeshed, though - just another idea that shouldn't prevent this PR from being merged.
