From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptables: add `meta.mainProgram`
Date: Tue, 03 Sep 2024 22:24:27 +0000
Message-ID: <339332.r2278623828@nixpkgs.nixlore.dev>
In-Reply-To: <339332@nixpkgs.nixlore.dev>
References: <339332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339332#pullrequestreview-2278623828
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's like 40 different binaries in `iptables`, I don't think it makes sense to set it, _especially_ since there's `ip6tables` as well.
