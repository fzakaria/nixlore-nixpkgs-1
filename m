From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 15:13:39 +0000
Message-ID: <387013.c2697979751@nixpkgs.nixlore.dev>
In-Reply-To: <387013@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#issuecomment-2697979751
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(package maintainer here) Following https://github.com/NixOS/nixpkgs/pull/386691#issuecomment-2696217572 and #386977, I echo @JohnRTitor: not very comfortable introducing `fish` as a dependency.
As I said in the previous comment, removing the flag (and installing the file unconditionally) is fine, as long as `fish` is not introduced as part of that change.
