From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki: wfGetDB deprecated
Date: Fri, 20 Sep 2024 15:36:18 +0000
Message-ID: <336773.c2364006228@nixpkgs.nixlore.dev>
In-Reply-To: <336773@nixpkgs.nixlore.dev>
References: <336773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336773#issuecomment-2364006228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the right fix: https://gerrit.wikimedia.org/r/c/mediawiki/extensions/ContributionScores/+/1051391/5/src/ContributionScores.php
