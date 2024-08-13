From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 18:19:34 +0000
Message-ID: <334379.c2286853752@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379#issuecomment-2286853752
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For complete reference, there is also https://github.com/NixOS/nixpkgs/pull/333857 that might be fixing the issue. Unfortunately, I am in holidays and cannot be in the proper conditions to give the necessary attention to the problem and produce a fix that is not going to blow up on us again. If the short term solution is a revert of boot counting, then let's revert. I agree that we should not break the generations of everyone that uses a dash in their specialisations names.

If we merge that one, then we should probably revert the earlier PR that added an assertion to disallow dashes.
