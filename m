From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: repair hydra build
Date: Fri, 23 Aug 2024 23:50:50 +0000
Message-ID: <336882.r2258253024@nixpkgs.nixlore.dev>
In-Reply-To: <336882@nixpkgs.nixlore.dev>
References: <336882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336882#pullrequestreview-2258253024
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Would probably be better if this explicitly states the 3 GB hydra.nixos.org limit (`max-output-limit`) and that `postFetch` is used to stay below it.

So if you have time to rephase the comment, please do so.

Appears to build fine, but I am not familiar with tinygo.
Still figured I should review this as one of the `chromium` maintainers, as we do that a lot in `chromium` and even have some additional and silly recompess tarball stuff.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
