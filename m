From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: create required tmpdir
Date: Tue, 19 Mar 2024 09:02:43 +0000
Message-ID: <296183.c2006399689@nixpkgs.nixlore.dev>
In-Reply-To: <296183@nixpkgs.nixlore.dev>
References: <296183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296183#issuecomment-2006399689
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this caused eval failures when `cfg.unixSocket` is not set explicitly. Proposed a trivial fix as:
- https://github.com/NixOS/nixpkgs/pull/297133
