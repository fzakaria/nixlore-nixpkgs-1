From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system mkdir, ln, and sh binaries
Date: Wed, 16 Jul 2025 07:02:42 +0000
Message-ID: <421414.r3023460422@nixpkgs.nixlore.dev>
In-Reply-To: <421414@nixpkgs.nixlore.dev>
References: <421414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421414#pullrequestreview-3023460422
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There's another reference to `/bin/mkdir` in xcformatter: https://github.com/facebookarchive/xcbuild/blob/dbaee552d2f13640773eb1ad3c79c0d2aca7229c/Libraries/xcformatter/Sources/DefaultFormatter.cpp#L176

Should we replace it too? Otherwise this looks good to me.

Reviewed-by: al3xtjames <al3xtjames@users.noreply.github.com>
