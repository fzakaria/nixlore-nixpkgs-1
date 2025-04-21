From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-leap
Date: Mon, 21 Apr 2025 20:02:08 +0000
Message-ID: <400513.c2819389397@nixpkgs.nixlore.dev>
In-Reply-To: <400513@nixpkgs.nixlore.dev>
References: <400513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400513#issuecomment-2819389397
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devurandom Yeah, the issue is with our KeySequence handler. We'll need to add an `#ifdef` so we can handle this edge-case (although it won't be an edge case for much longer).
