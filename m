From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_apply_patch_to_fix_SplitPCM:_Dev?= =?utf-8?q?ice_argument_may_not_b=E2=80=A6?=
Date: Thu, 21 Dec 2023 14:44:10 +0000
Message-ID: <272991.c1866397579@nixpkgs.nixlore.dev>
In-Reply-To: <272991@nixpkgs.nixlore.dev>
References: <272991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272991#issuecomment-1866397579
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR will cause a whole lot of rebuilds because it's a dependency of alsa-lib, so maybe this should target staging and not master.
