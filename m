From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Wed, 28 Feb 2024 02:13:49 +0000
Message-ID: <285264.r1905156509@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#pullrequestreview-1905156509
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've temporarily added 42c5c2b368c90ef559f3b459a6f0797ce2e48854 as an ad hoc pre-release check of sorts. Upstream's own checks will be improved, so this should be a one-off occurrence.
If CI passes here, we can make another patch release. Then rebase away that commit.
