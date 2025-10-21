From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .
Date: Tue, 21 Oct 2025 06:27:05 +0000
Message-ID: <400766.c3424904093@nixpkgs.nixlore.dev>
In-Reply-To: <400766@nixpkgs.nixlore.dev>
References: <400766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400766#issuecomment-3424904093
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is closed to being merged, we need to meet the following hard requirements to proceed:
1. The string content `meta.longDescription` contains an extra indentation, making the file fail the formatting check.
2. According to the current [`pkgs/README.md` meta-attributes policies](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), `meta.description` MUST NOT start with a definite/indefinite article.

For the `meta.longDescription`, I personally hope that it follows the [current documentation policy to place one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line).

My previous change suggestions should resolve all the above issues.
