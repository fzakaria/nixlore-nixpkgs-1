From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.11] gnutls: 3.8.3 -> 3.8.4
Date: Sun, 24 Mar 2024 15:08:58 +0000
Message-ID: <298604.c2016839379@nixpkgs.nixlore.dev>
In-Reply-To: <298604@nixpkgs.nixlore.dev>
References: <298604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298604#issuecomment-2016839379
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a build regression for musl.  For stable I guess that should be weighed against the security impact.  (I haven't looked into what the issue is beyond that it's "medium", so I'm not qualified to have an opinion on that.)  (I'll try to fix it but no promises.)
