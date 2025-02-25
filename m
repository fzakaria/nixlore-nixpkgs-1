From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: add patch removing const statement
Date: Tue, 25 Feb 2025 08:11:53 +0000
Message-ID: <381493.r2640012960@nixpkgs.nixlore.dev>
In-Reply-To: <381493@nixpkgs.nixlore.dev>
References: <381493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381493#pullrequestreview-2640012960
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for your pull request!

Please excuse the late response from me. In general, I have nothing against this PR and would support it if it fixes build failures.

However, since I do not use macOS, could you please post a failed build log of this package before and a successful build log after this PR? Please reword the commit message to actually address the issue at hand, and mention macOS. Otherwise, I would agree with @cafkafk to only include this patch for `stdenv.isDarwin`.
