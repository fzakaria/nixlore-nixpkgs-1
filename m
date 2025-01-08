From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 01:13:32 +0000
Message-ID: <371449.r2535628139@nixpkgs.nixlore.dev>
In-Reply-To: <371449@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#pullrequestreview-2535628139
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Typo in PR title: should be `neurokit2`.

After addressing these remaining issues, lease rewrite your commits so that one addresses biosppy and one addresses neurokit2.

I think it should be possible to enable the neurokit2 tests, potentially disabling one if it's hanging, although `mne` is broken right now; see #370107.
