From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sun, 10 Dec 2023 12:50:46 +0000
Message-ID: <273146.c1848956647@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848956647
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a better solution would be a defined magic value for the data fields which is documented as "no consent given". This way, not giving consent would be explicit and (in contrast to the comment solution) also machine readable. From a GDPR perspective, this might be mandated anyways.

I think that's a good idea if we end up with GitHub accounts really not being mandatory! Let's see what comes out of the discussion in https://github.com/NixOS/nixpkgs/pull/273220 first though
