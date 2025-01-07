From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 23:20:26 +0000
Message-ID: <279676.r2535551579@nixpkgs.nixlore.dev>
In-Reply-To: <279676@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#pullrequestreview-2535551579
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how much `getExe` is required over harcoding `/bin/foo`, but I'm confident that it is preferred.
