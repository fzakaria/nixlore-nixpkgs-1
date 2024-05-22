From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: 1.114.0 -> 1.117.0
Date: Wed, 22 May 2024 12:41:08 +0000
Message-ID: <312720.r2071075836@nixpkgs.nixlore.dev>
In-Reply-To: <312720@nixpkgs.nixlore.dev>
References: <312720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312720#pullrequestreview-2071075836
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 312720 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on `x86_64-linux`

  1 package built:

- pulsar

Tested basic functionalities of the binary, no apparent issue for me.

Reviewed-by: bryango <bryango@users.noreply.github.com>
