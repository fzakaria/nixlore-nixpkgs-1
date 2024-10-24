From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cx-freeze: revert disable check from #340104
Date: Thu, 24 Oct 2024 18:30:56 +0000
Message-ID: <349213.c2436079587@nixpkgs.nixlore.dev>
In-Reply-To: <349213@nixpkgs.nixlore.dev>
References: <349213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349213#issuecomment-2436079587
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`easyabc` is stuck with Python 3.9. Adding an override for `cx-freeze` (primarily for ignoring the supported Python releases) there would be needed at one point in the future.
