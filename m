From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Sat, 19 Oct 2024 22:16:53 +0000
Message-ID: <273241.c2424241422@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-2424241422
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that might be a bit more difficult than expected. Of the components, only the `sysbox-runc` repository has version tag branches. However, even that repo is only meant to be built from the `sysbox` repository because it uses relative path overrides for `sysbox-ipc` and `sysbox-libs` in its `go.mod`.

https://github.com/nestybox/sysbox-runc/blob/1b440ff266841f3d2d296e664122a9e29ceb9fd8/go.mod#L81
