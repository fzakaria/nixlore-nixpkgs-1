From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Fri, 15 Aug 2025 07:34:00 +0000
Message-ID: <413255.c3190847903@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3190847903
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The FEX derivation explicitly disables it

enables* (It used to be explicitly disabled I think)

But yes, on non-4k pagesize you need to do `fex.overrideAttrs { doCheck = false; }` or run in a 4k pagesize VM.
