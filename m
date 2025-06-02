From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 02 Jun 2025 15:12:41 +0000
Message-ID: <401565.c2931203280@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2931203280
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the exact interpretation depends on the underlying software

I'd make a distinction between the "data format" (libconfuse) and the "underlying software" (postsrsd and others).

I expect the module system to abstract away details about the data format. In the same way that I don't need to escape a literal `"` for injection into a json string, I wouldn't expect to need to escape a literal `${FOO}` for injection into a libconfuse string.
