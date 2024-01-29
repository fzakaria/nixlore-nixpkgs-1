From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify the current, breaking, Keyd module & configs
Date: Mon, 29 Jan 2024 19:15:46 +0000
Message-ID: <284797.c1915394643@nixpkgs.nixlore.dev>
In-Reply-To: <284797@nixpkgs.nixlore.dev>
References: <284797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284797#issuecomment-1915394643
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing - we should probably make the socket dependent on the actual version (ref the comments) and stick it into `passthru' so we can reference it in the module rather than having it hardcoded twice.
