From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timezone: stop using mode direct-symlink for linking localtime
Date: Mon, 29 Jan 2024 21:14:06 +0000
Message-ID: <284641.c1915581904@nixpkgs.nixlore.dev>
In-Reply-To: <284641@nixpkgs.nixlore.dev>
References: <284641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284641#issuecomment-1915581904
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indirection wasn't introduced in my PR, it was introduced before in 0762396d68a21f82eed7044f361764b573c7f3e0 -- with justification.

If this turns out to be fine anyway -- given that it's the last use of `direct-symlink` in nixpkgs, maybe we should remove or at least deprecate the mode as well?
