From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 06:48:46 +0000
Message-ID: <381668.c2661283171@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2661283171
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghborg happy. Now it reports [0 package removed](https://github.com/NixOS/nixpkgs/actions/runs/13352569989/attempts/1#summary-37291037377) (c.f. previous implementation leads to [2 packages removed](https://github.com/NixOS/nixpkgs/actions/runs/13302608858/attempts/1#summary-37146864727); this is what we are trying to avoid). Also tested that the derivations are unchanged (so trivial rebuild).
