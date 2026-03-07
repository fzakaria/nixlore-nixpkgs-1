From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Sat, 07 Mar 2026 08:18:15 +0000
Message-ID: <391473.c4015934275@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473#issuecomment-4015934275
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to just move that line out of the coredump module, and into something universal?
