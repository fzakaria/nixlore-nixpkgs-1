From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 11:36:23 +0000
Message-ID: <278454.c1918931990@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1918931990
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi for the `pydantic` issue, I think the cleanest option would be to open a PR upstream to update their code to v2 and accommodate its breaking changes. We could then `fetchpatch` the PR for packaging purposes.

Let me know if that gives you trouble, and I'll work on it when I have cycles to spare.
