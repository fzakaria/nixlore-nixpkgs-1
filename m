From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Sat, 23 Nov 2024 17:09:32 +0000
Message-ID: <358248.c2495543289@nixpkgs.nixlore.dev>
In-Reply-To: <358248@nixpkgs.nixlore.dev>
References: <358248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358248#issuecomment-2495543289
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw postgresql 13 to 17 build fine for me on this branch with system integrity protection enabled on macos 15.1.1.
>
> I have no way to test macos <15 though.

Interesting. I'm testing on the community builder with macos 14.7.1.

I'll test it again to rule out the builder being overloaded or so as the reason.... yeah - still times out at some point.

I'll play a bit with different options for running the tests in parallel or not.
