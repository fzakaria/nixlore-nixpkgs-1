From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 13:15:17 +0000
Message-ID: <393359.c2766195907@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2766195907
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#379602 tracks the PRs that fixes Python packages' `<pkg>.overrideAttrs` support.

Merging all the PRs currently listed will bring basic support of `<pkg>.overrideAttrs` to all the attributes, while merging the non-staging PRs in the list will enable overriding non-check-related attributes with `<pkg>.overrideAttrs`.
