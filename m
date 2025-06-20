From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: don't set KDF rounds for host keys
Date: Fri, 20 Jun 2025 14:14:23 +0000
Message-ID: <415385.c2991793697@nixpkgs.nixlore.dev>
In-Reply-To: <415385@nixpkgs.nixlore.dev>
References: <415385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415385#issuecomment-2991793697
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree this is fine to get rid of. Host keys aren't encrypted so rounds won't matter because it's only for the password KDF.
