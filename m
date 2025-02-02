From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 19:23:23 +0000
Message-ID: <378176.c2629522342@nixpkgs.nixlore.dev>
In-Reply-To: <378176@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#issuecomment-2629522342
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp: I’ve pushed a new version with the `hash` properties and pinning the version number of the SpiderMonkey build. I’ve also seen that they now have the build script fix I’ve patched upstream, but including it with `fetchpatch` gives me a 403 Forbidden error. It seems that their Gitea instance blocks request without a browser-like user agent, manually setting `-A Mozilla…` works with curl. I guess in this case it makes sense to include the patch in nixpkgs rather than spoofing the agent to fetch it?
