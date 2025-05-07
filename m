From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix update providers script and update aws terraform provider to prove it works
Date: Wed, 07 May 2025 23:40:53 +0000
Message-ID: <405081.c2860806507@nixpkgs.nixlore.dev>
In-Reply-To: <405081@nixpkgs.nixlore.dev>
References: <405081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405081#issuecomment-2860806507
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Tnx for a quick look at this PR.

Could a solution be to check:
- if current version is already unstable then take last version even if it unstable
- if current version is stable then take the last stable version

Or do you propose some other solution?
