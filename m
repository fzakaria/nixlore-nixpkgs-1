From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beets: 2.3.0 -> 2.3.1
Date: Wed, 14 May 2025 14:52:50 +0000
Message-ID: <407003.c2880548497@nixpkgs.nixlore.dev>
In-Reply-To: <407003@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003#issuecomment-2880548497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changelog for reference: [beetbox/beets@`v2.3.1` (release)](https://github.com/beetbox/beets/releases/tag/v2.3.1)
> Everything compiles. I am wondering why the poetry version pin doesn't need to be relaxed, as beets 2.3.1 pins it to <2, yet we have >=2 in nixpkgs.

It seems relevant only for pipx, according to:

https://github.com/beetbox/beets/pull/5782/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711

> Also, is there a reason to keep around the optional lists in dependencies and nativeCheckInputs, since now both unstable and stable beets are above the version that is checked for? Sorry if that was discussed elsewhere.

This was not discussed in #405156 and it should have been! Thanks for noticing this.
