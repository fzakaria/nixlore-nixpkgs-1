From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 22:39:54 +0000
Message-ID: <378226.c2667082502@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2667082502
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's probably a better idea to wait for other PRs to get rid of their dependency on ROCm 5.7 and then merge this afterwards.

On top of that:

In the update PR for ROCm 6.3 people are talking about torch maybe still having some issues with that version. We should probably even confirm that everything is working as expected with 6.3, before we remove 5.7, so that we don't turn any issues that torch has with 6.3 into issues that block merging 6.3, because we can switch back to or stay on 5.7 for a time.
