From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 12:57:47 +0000
Message-ID: <273942.c1853871243@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1853871243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is that problematic?

Different "extensions" of `lib` may disagree about certain functions.
Furthermore, for any component to require a custom `lib` is bad UX, because it makes its problem "someone else's" problem.

> How would you suggest adding functions to lib

Make a PR to nixpkgs.

What is the use case?
Customizing `lib` (in an of itself) is probably not a life goal for you.
