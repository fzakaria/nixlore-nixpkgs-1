From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: fix tests flakiness in 2.6.0 version
Date: Fri, 16 Feb 2024 15:35:16 +0000
Message-ID: <289294.c1948641403@nixpkgs.nixlore.dev>
In-Reply-To: <289294@nixpkgs.nixlore.dev>
References: <289294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289294#issuecomment-1948641403
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds are broken due to #289254, you need both PRs to fix builds on aarch64-darwin.
