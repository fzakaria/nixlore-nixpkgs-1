From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.4 -> 0.7.5
Date: Thu, 06 Mar 2025 15:38:35 +0000
Message-ID: <382251.c2704207728@nixpkgs.nixlore.dev>
In-Reply-To: <382251@nixpkgs.nixlore.dev>
References: <382251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382251#issuecomment-2704207728
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The change you've made to fetch-cargo-vendor.nix has already been added, so there's no need to include it, once you've rebased.
> 
> @TomaSajt I did not see anything. Could you please point it out for me?

I'm not sure I understand what you mean by not seeing anything.

To clarify, you have added a like to `fetch-cargo-vendor.nix` in this PR, but that change has also been done in a different PR: https://github.com/NixOS/nixpkgs/commit/90ca0500a33ac0331d8f14fed7da5cf0d1b63a72, which is already merged.

GitHub is not complaining about merge conflicts, since the change is EXACTLY the same.

In any case, please rebase your PR on master.
