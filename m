From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 13 Dec 2023 15:43:50 +0000
Message-ID: <273935.c1854173100@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing these checks were off by default.

-----

As mentioned in discussions with @piegamesde in earlier threads, I'm open to the idea of adding such checks to the module system `types`. Conceptually they are checks on the output of the type, and normally they don't have to run because `merge` has the responsibility to return a correct instance of the output type.
cc @infinisil wdyt?
