From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Wed, 13 Mar 2024 16:37:59 +0000
Message-ID: <295587.c1994921458@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1994921458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is literally a dead and broken code, since the upstream repo disappeared.

The only dead code is the fetcher. I can replace it with a `requireFile` if you'd like.

> Including security bugs (that will be discovered some day) that we will not patch (since we are mere packagers)?

Why would we not patch security bugs when they're discovered?

Also, should that happen, the appropriate action would still not be immediate removal but simply marking the package as insecure.

If a known secuirty issue isn't fixed for months or years, only then I'd start thinking about removal.
