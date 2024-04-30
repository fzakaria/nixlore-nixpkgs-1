From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.anthropic: 0.19.1 -> 0.25.6
Date: Tue, 30 Apr 2024 18:33:03 +0000
Message-ID: <307401.c2086476410@nixpkgs.nixlore.dev>
In-Reply-To: <307401@nixpkgs.nixlore.dev>
References: <307401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307401#issuecomment-2086476410
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.25.7 is now out.

Also it looks like we need to disable `test_copy_build_request` because it flags a memory leak. There may be actually be a memory leak, but we likely aren't going to be the ones to solve it, and they are releasing the version anyhow.
