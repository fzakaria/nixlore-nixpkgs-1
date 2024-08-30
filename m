From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 30 Aug 2024 06:52:19 +0000
Message-ID: <335342.c2320255639@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2320255639
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(for early warning: it's a bug ~~on macOS only~~ affecting *all installations*, likely providing root privilege escalation. mitigations are to use something older or to use Lix. ~~there's another possible mitigation which I would prefer not to reveal before the report to not leak exploit details~~ nope that mitigation would block the original variant but not any of the further ones that were found. just don't use nix 2.24 until this is fixed)
