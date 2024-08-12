From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger-autosync: fix build with Python 3.12 and don't propagate ledger and hledger
Date: Mon, 12 Aug 2024 19:04:46 +0000
Message-ID: <334202.c2284718907@nixpkgs.nixlore.dev>
In-Reply-To: <334202@nixpkgs.nixlore.dev>
References: <334202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334202#issuecomment-2284718907
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should just bump to the current Git HEAD. The conversion to pytest was actually after the latest release, and upstream was [planning on cutting a release in July](https://github.com/egh/ledger-autosync/issues/143). That hasn’t yet happened, but there’s been a lot of clean‐up and fixes since, so if upstream thought it was ready for release I say we should just bump.

(I was looking at these packages a while ago but paged out most of the memories…)
