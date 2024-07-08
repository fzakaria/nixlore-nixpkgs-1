From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 14:00:48 +0000
Message-ID: <325128.c2214161698@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2214161698
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If every minor clean‐up has to be split into one PR per package

I am not talking about every minor cleanup. 

I am talking about "maintenance updates".

"Maintenance updates" has a large latitude of meaning.

I am doing a maintenance update on the SDL ecosystem, since the original maintainers retired.
I am not introducing any new package. I am merely reworking the code.
And it is causing mass rebuilds: 

- https://github.com/NixOS/nixpkgs/pull/308379
- https://github.com/NixOS/nixpkgs/pull/324837

I tried to do maintenance updates to mesa expressions, and a single whitespace after a `-D` caused mass rebuilds.

Maintenance updates are not necessarily minor cleanups.

> I think doing some tidying up along the way is reasonable. 

I agree with you here. 
However, there are many people - and among them, many people with commit bit - that don't.
And they can easily embargo a PR.
