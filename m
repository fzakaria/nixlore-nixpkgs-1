From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Tue, 25 Jun 2024 22:05:00 +0000
Message-ID: <322284.c2190049906@nixpkgs.nixlore.dev>
In-Reply-To: <322284@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#issuecomment-2190049906
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `genericUpdater` is also used by `directoryListingUpdater` and `httpTwoLevelsUpdater`. Please update them so that they become aware of the new `allowedVersions` parameter.

Oh, huh. I just noticed `directoryListingUpdater` has `extraRegex` which possibly does the same thing, but in Python? Should we deprecate that? Or should I use `extraRegex` as the name of this thing instead?
