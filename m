From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [Backport release-23.11]: cargo-* tools updates
Date: Sat, 23 Mar 2024 08:10:29 +0000
Message-ID: <298302.c2016406042@nixpkgs.nixlore.dev>
In-Reply-To: <298302@nixpkgs.nixlore.dev>
References: <298302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298302#issuecomment-2016406042
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, I didn't notice that the aforementioned PR actually does not _update_ the `rustc` version on stable, but only introduce a new attribute for the newer rust infra.

I am not sure whether we want to introduce patches only on the `release-23.11` branch just to make some of the packages from this PR compile with another rust infra than on `master`.
I suppose not, so I think I will rebase this PR shortly to remove all patches that touch packages that do not build.

Sorry for the confusion here.
