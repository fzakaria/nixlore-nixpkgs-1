From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sat, 05 Jul 2025 09:57:29 +0000
Message-ID: <422673.c3038653271@nixpkgs.nixlore.dev>
In-Reply-To: <422673@nixpkgs.nixlore.dev>
References: <422673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422673#issuecomment-3038653271
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that the failing test is flaky / non-reproducible, if so then we can probably just disable it. Also it could be that something between 8c3e3dadcca7103f735bbde2bf7e0d9321149b07...c860cf0b3a0829f0f6cf344ca8de83a2bbfab428 broke it, but it would be hard to bisect (due to the long build time)...
