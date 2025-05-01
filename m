From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: misc fixes
Date: Thu, 01 May 2025 21:03:31 +0000
Message-ID: <403419.c2845773076@nixpkgs.nixlore.dev>
In-Reply-To: <403419@nixpkgs.nixlore.dev>
References: <403419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403419#issuecomment-2845773076
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably doesn't make a difference in terms of whether we will hit next staging-next or not. Even if we rebuild now, we'd still make that, right?

But yeah, the question is whether the removal of a `doJailbreak` is worth that many rebuilds - maybe put that together with something else that comes up.
