From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 13:42:25 +0000
Message-ID: <415695.c2962791740@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962791740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they might lack proper sandboxing between different processes.

At least qtwebengine supports process isolation and sandboxing, and e.g. qutebrowser makes use of them.

> That is _not_ a security issue with electron, but rather of any "browser" misusing electron in a way it was never intended to work. We _should_ get rid of those electron browsers tbh...

I'm not aware of any browser using electron but if there is one that indeed wouldn't be a good idea.
