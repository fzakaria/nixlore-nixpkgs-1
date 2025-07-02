From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Wed, 02 Jul 2025 17:05:19 +0000
Message-ID: <421579.c3028609889@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3028609889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could split up a set of "inputs", "outputs", and "lib" (for functions),

The problem is that there is no clear distinction between inputs and outputs. Some are both.

So, in terms of making the equals operation faster, we could just split "values" from "functions" at first (?).
