From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 03:32:10 +0000
Message-ID: <299241.r1965103947@nixpkgs.nixlore.dev>
In-Reply-To: <299241@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#pullrequestreview-1965103947
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing I was going for in the PR (which was hand-crafted instead of tool-assisted) was _uniformity_, and in this case following the convention of roughly half this file.

I'd rather have one way or the other, not some mishmash.
