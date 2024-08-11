From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: add patch to fix hydra failure
Date: Sun, 11 Aug 2024 13:38:30 +0000
Message-ID: <333764.c2282764438@nixpkgs.nixlore.dev>
In-Reply-To: <333764@nixpkgs.nixlore.dev>
References: <333764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333764#issuecomment-2282764438
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's the same SIGPIPE, but at least it presents itself as a SIGPIPE instead of the error code.
