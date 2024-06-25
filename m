From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Tue, 25 Jun 2024 21:25:18 +0000
Message-ID: <322284.r2139896193@nixpkgs.nixlore.dev>
In-Reply-To: <322284@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#pullrequestreview-2139896193
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`genericUpdater` is also used by `directoryListingUpdater` and `httpTwoLevelsUpdater`. Please update them so that they become aware of the new `allowedVersions` parameter.
