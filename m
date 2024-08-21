From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Wed, 21 Aug 2024 13:20:22 +0000
Message-ID: <320346.c2302044712@nixpkgs.nixlore.dev>
In-Reply-To: <320346@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#issuecomment-2302044712
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj, sorry for the delay, 

The multiple delay has been too long. I lose context of things.

> I think I've addressed all your points on the latest force push.

No. [See](https://github.com/NixOS/nixpkgs/pull/320346/files#r1710334042).

`autoconf`, `automake` should be in `nativeBuildInputs`.

You did not even test building the package. The build is failing.

I have already been very clear on what needs to be done.
