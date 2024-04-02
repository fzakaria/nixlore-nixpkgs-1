From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename nixfmt to nixfmt-classic
Date: Tue, 02 Apr 2024 18:44:56 +0000
Message-ID: <300468.r1974644109@nixpkgs.nixlore.dev>
In-Reply-To: <300468@nixpkgs.nixlore.dev>
References: <300468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300468#pullrequestreview-1974644109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(reviewed in the formatting team meeting)

Other than the suggestion, looking good!

Detailed discussion
- Main motivation: Avoid people being confusing when `nixfmt` suddenly changes completely
  - Deprecate the `nixfmt` attribute for now, rename to `nixfmt-classic` seems reasonable
  - Can continue using `nixfmt-rfc-style` for now, no hurry to reuse the `nixfmt` attribute

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
