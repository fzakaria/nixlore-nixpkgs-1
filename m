From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `meta.position` specification is not overridable via `<pkg>.overrideAttrs` overriding
Date: Mon, 30 Mar 2026 17:52:33 +0000
Message-ID: <295907.c4156973008@nixpkgs.nixlore.dev>
In-Reply-To: <295907@nixpkgs.nixlore.dev>
References: <295907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295907#issuecomment-4156973008
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed because overriding `pos` is the answer, right?

To be honest, I think we should've used `pos` from the start instead of `meta.position`. It is just something that I don't think should be put in `meta`. Also `meta.mainProgram` should also not be put in `meta`.

And the attr pos of `meta.maintainers` may be a better default value of `pos`?
