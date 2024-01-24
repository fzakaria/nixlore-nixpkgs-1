From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libunwind: fixes for exotic platforms
Date: Wed, 24 Jan 2024 15:07:04 +0000
Message-ID: <278817.c1908320657@nixpkgs.nixlore.dev>
In-Reply-To: <278817@nixpkgs.nixlore.dev>
References: <278817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278817#issuecomment-1908320657
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it was already building fine in pkgsStatic on aarch64 — should we restrict this to just dynamic aarch64 musl?
