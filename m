From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make ``HAProxy`` configuration more Nix-friendly using structured options instead of raw strings
Date: Tue, 13 May 2025 15:35:47 +0000
Message-ID: <406223.c2877002918@nixpkgs.nixlore.dev>
In-Reply-To: <406223@nixpkgs.nixlore.dev>
References: <406223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406223#issuecomment-2877002918
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested in knowing how you plan to tackle the ordering issue. I came across a similar issue when converting attrsets to strings in 39144ea37f881184778d38ebd78c53b30da0153e.
