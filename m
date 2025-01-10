From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 18:34:32 +0000
Message-ID: <287852.r2543273755@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#pullrequestreview-2543273755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I read through the code and built the `painter` Factor application mentioned in the documentation; all looks good.

It would still be great if we could eventually stop depending on the directory layout and the name of the unpacked source directory, but that probably requires the upstream support of out-of-tree vocabulary to become mature (as discussed in https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719833533). For now, let's make Factor packaging possible by merging this.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
