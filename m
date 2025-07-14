From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Mon, 14 Jul 2025 00:57:50 +0000
Message-ID: <423933.c3067464178@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3067464178
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I ran into a bunch of stdenv hooks issues with __structuredAttrs on this one. Since `placeholder` works, I propose we stick to keeping  __structuredAttrs out of this change and introduce it at some later point. Let me know what you think about the current set of changes.
