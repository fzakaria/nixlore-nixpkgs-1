From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Wed, 26 Jun 2024 06:41:41 +0000
Message-ID: <321785.c2190931088@nixpkgs.nixlore.dev>
In-Reply-To: <321785@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#issuecomment-2190931088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the 1st commit has only a misleading title, but correct contents, it can be removed IMO.

Not sure why you think it an be removed.

My primary concern when deciding on commit contents is ease of reviewing and similar `git blame` archaeology. As a result, I tend to make commits minimal, to be reviewed one-by-one. Each commit applied individually (after all dependencies were already applied) should also keep the tree in a good state (again to keep bisection working), which enforces topological ordering on the commits.
