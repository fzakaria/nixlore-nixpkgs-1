From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Tue, 05 Nov 2024 23:39:23 +0000
Message-ID: <338264.r2416990890@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#pullrequestreview-2416990890
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Bootstrapping from a binary tarball seems more reliable than everything we tried before.

Not updating tests is okay. They are cumbersome to update, and do not really work anyway. What we need is a maintained toy/example/test project that is nix/NixOS compatible. Not aware of any right now.

I plan to merge this on Thursday unless there is some hard blocker discovered in the meantime.

Reviewed-by: layus <layus@users.noreply.github.com>
