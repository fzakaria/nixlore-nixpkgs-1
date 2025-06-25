From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_star_2.7.10b_=E2=86=92_2.7.11b?=
Date: Wed, 25 Jun 2025 15:59:33 +0000
Message-ID: <419752.c3005316082@nixpkgs.nixlore.dev>
In-Reply-To: <419752@nixpkgs.nixlore.dev>
References: <419752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419752#issuecomment-3005316082
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STAR doesn't seem to support any architecture other than x86_64. There are some unmerged pull requests in their repository to add support for aarch64.

However, Conda appears to have builds for aarch64, so adding support might not be difficult. Unfortunately, I don't have access to aarch64 hardware for testing.

If you can test it thoroughly, I can enable aarch64-darwin.
