From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `mkPackageOptionMD` with `mkPackageOption`
Date: Fri, 01 Dec 2023 00:27:59 +0000
Message-ID: <271247.r1758757689@nixpkgs.nixlore.dev>
In-Reply-To: <271247@nixpkgs.nixlore.dev>
References: <271247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271247#pullrequestreview-1758757689
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good overall. `optionsJSON` output is identical, so we can be sure nothing broke. only thing we disagree with is adding a deprecating `warn` already (and without even mentioning it in the release notes)
