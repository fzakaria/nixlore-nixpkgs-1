From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Sun, 29 Oct 2023 10:31:25 +0000
Message-ID: <262047.c1784060157@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#issuecomment-1784060157
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It can't flip Nix's built-in checks that run after realisation.

That's fine in this case, since I've discarded the disallowedRequisites-based approach. Thanks!
