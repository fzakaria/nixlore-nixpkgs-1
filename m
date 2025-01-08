From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.24.4 -> 0.24.6
Date: Wed, 08 Jan 2025 12:23:48 +0000
Message-ID: <371928.c2577546149@nixpkgs.nixlore.dev>
In-Reply-To: <371928@nixpkgs.nixlore.dev>
References: <371928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371928#issuecomment-2577546149
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most Tree-sitter PRs are supposed to target the `staging` branch since they cause mass rebuilds (see https://github.com/NixOS/nixpkgs/pull/368952, https://github.com/NixOS/nixpkgs/pull/369292, etc).
