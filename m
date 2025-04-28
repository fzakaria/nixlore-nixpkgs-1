From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 28 Apr 2025 03:08:54 +0000
Message-ID: <401565.c2833870554@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2833870554
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any examples where not escaping the `${` would be more surprising?

As a nixos user, if I see a string option, I expect to be a plain, uninteresting string, not some DSL. If the type is something like "libconfuse config", then I agree with you that we should not escape these `${...}` expressions!
