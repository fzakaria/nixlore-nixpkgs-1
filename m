From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fireqos: fix service not being enabled
Date: Tue, 03 Dec 2024 10:01:11 +0000
Message-ID: <361402.r2475158828@nixpkgs.nixlore.dev>
In-Reply-To: <361402@nixpkgs.nixlore.dev>
References: <361402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361402#pullrequestreview-2475158828
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wow, that service was broken since it was introduced back in 2017 by 2316f16ac0dc9ae0a384ab25a5f5b5337e8d705e. Nobody tried to use it apparently since then. :slightly_smiling_face:

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
