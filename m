From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Mon, 18 Dec 2023 04:31:21 +0000
Message-ID: <273935.c1859534033@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1859534033
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit miffed at the response (or lack thereof), which I suspect may stem from a small misunderstanding of the impact:

> Good thing these checks were off by default.

While these checks are "off by default", OfBorg runs a pass with these checks enabled so this should mean significantly better PR throughput, and much less OfBorg wait times.
