From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.28.3 -> 0.28.4
Date: Sat, 26 Jul 2025 17:52:02 +0000
Message-ID: <425182.c3122184243@nixpkgs.nixlore.dev>
In-Reply-To: <425182@nixpkgs.nixlore.dev>
References: <425182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425182#issuecomment-3122184243
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, issue is git export-subst (https://github.com/NixOS/nixpkgs/issues/84312), fixed in https://github.com/NixOS/nixpkgs/pull/425182/commits/b94c2d8677ba7fee4dde51a6a6eb937ed20a5d6b, see comment for details.
