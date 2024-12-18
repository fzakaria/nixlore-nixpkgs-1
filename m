From: "s1syph0s" <s1syph0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Wed, 18 Dec 2024 11:55:47 +0000
Message-ID: <363684.c2551132595@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2551132595
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo Is there an update regarding this PR? The CI failed for several reasons. The `nixpkgs-lib-tests` failed because it could find the `release.nix`, and the other jobs failed because the operation was cancelled (in nixpkgs-manual-build I found the cancelled entry in the log, and I couldn't download the log from nixos-manual-build).
