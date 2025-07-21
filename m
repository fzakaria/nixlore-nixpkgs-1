From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 21 Jul 2025 13:25:39 +0000
Message-ID: <424162.c3096786925@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3096786925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `llvmPackages_21` exists on `staging`. So we can either:
- Keep it as is and have the `pull_request_target` Eval fail.
- Change it here already and have the `push` Eval fail. Edit: This would also fail builds on hydra for this branch, so not an option.

gnah...
