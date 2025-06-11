From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Wed, 11 Jun 2025 10:54:00 +0000
Message-ID: <415259.c2962212645@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2962212645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, interesting logic.

I see multiple options here:
- Ignore codeowners for approval labels
- Do the same as previously, and add the by-package-maintainer approval label when any codeowner approves, too
- Add a new `12.approved-by: codeowner` label

Any preference, anyone?
