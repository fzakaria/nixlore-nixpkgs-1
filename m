From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: Adds RTK remote crate
Date: Fri, 01 Nov 2024 23:57:11 +0000
Message-ID: <353018.r2411007756@nixpkgs.nixlore.dev>
In-Reply-To: <353018@nixpkgs.nixlore.dev>
References: <353018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353018#pullrequestreview-2411007756
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a useful module to enable.

Some formatting nits:
 - please consider renaming to `rtkSrc` to match the other fixed-output derivations in this expression
 - please move to above `swigUnstable` next to the other fixed-output derivations and add an extra linebreak (unfortunately `nixfmt` doesn't deal with this)
