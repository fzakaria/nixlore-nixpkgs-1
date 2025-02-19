From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Wed, 19 Feb 2025 21:29:39 +0000
Message-ID: <376590.c2669802004@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2669802004
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, that cp doesn't look right to me in general? A crate could totally depend on a symlink in its tree actually being a symlink. I don't think it's right that we dereference them at all?

A reasoning has been mentioned in the [commit](https://github.com/NixOS/nixpkgs/commit/5ce282e57e6f265ac81b964ecc0e6cf16c5aa07f) message at the time.
