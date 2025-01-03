From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 16:17:29 +0000
Message-ID: <370445.c2569485149@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2569485149
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the Facebook libraries (`folly`, `edencommon`, etc.) are only huge rebuilds on Linux, which this PR shouldn’t rebuild. So I think a lot of this can still go straight to `master` – presumably everything except the changes in https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568753649.
