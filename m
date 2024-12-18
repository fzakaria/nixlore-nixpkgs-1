From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmpfiles.d permissions not applied on activation
Date: Wed, 18 Dec 2024 18:25:48 +0000
Message-ID: <365584.c2551999028@nixpkgs.nixlore.dev>
In-Reply-To: <365584@nixpkgs.nixlore.dev>
References: <365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365584#issuecomment-2551999028
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are your rules conflicting with `StateDirectory` type declarations? not enough information available, please provide details required

manually running `systemd-tmpfiles` with `SYSTEMD_LOG_LEVEL=debug` as an environment variable could be helpful as well
