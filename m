From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 13 Dec 2023 21:42:19 +0000
Message-ID: <273935.c1854744654@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854744654
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in discussions with @piegamesde in earlier threads, I'm open to the idea of adding such checks to the module system types. Conceptually they are checks on the output of the type, and normally they don't have to run because merge has the responsibility to return a correct instance of the output type.

That aside, I don't want this PR to delve into a discussion around how the module system types could be improved.
