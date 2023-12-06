From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 14:45:47 +0000
Message-ID: <268130.c1843032941@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#issuecomment-1843032941
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `pygeos`is deprecated
> 2. The offending tests are just skipped with `skipif` and `GEOS` version condition
> 
> Feedback appreciated...
> 

@nialov , thank you very much for this investigation. As I said in previous comment, we can keep GEOS 3.11 for some time. After that we deprecate pygeos.
