From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: drop unused libsoup dependency
Date: Wed, 16 Apr 2025 10:48:29 +0000
Message-ID: <399139.c2809193974@nixpkgs.nixlore.dev>
In-Reply-To: <399139@nixpkgs.nixlore.dev>
References: <399139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399139#issuecomment-2809193974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, transitive dependencies should be fine to rely on propagation. Here it is a bit weird since the transitive dependency (`soup3-sys` crate) is built as part of the same derivation but so since it is expected that the binding (`webkitgtk` crate) will follow the dependencies of the base package, it should not matter.
