From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colord: 1.4.6 -> 1.4.7, refactor
Date: Fri, 28 Mar 2025 23:46:50 +0000
Message-ID: <394141.c2762871898@nixpkgs.nixlore.dev>
In-Reply-To: <394141@nixpkgs.nixlore.dev>
References: <394141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394141#issuecomment-2762871898
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused problems in https://github.com/NixOS/nixpkgs/pull/283184#issuecomment-1937804083

However, the nixos tests pass. Those tests essentially run on a fresh machine each attempt, so this *should* be fine, as far as i understand.

Edit: Hmm, seems those tests literally only check the install, not whether it actually does work. Drafting until i have that figured out.
