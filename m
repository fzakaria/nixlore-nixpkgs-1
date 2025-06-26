From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_star_2.7.10b_=E2=86=92_2.7.11b?=
Date: Thu, 26 Jun 2025 12:42:00 +0000
Message-ID: <419752.c3008358419@nixpkgs.nixlore.dev>
In-Reply-To: <419752@nixpkgs.nixlore.dev>
References: <419752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419752#issuecomment-3008358419
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I suggest we merge [PR 419937](https://github.com/NixOS/nixpkgs/pull/419937) as it is, and then look into enabling x86_64-darwin, and then aarch64-linux & aarch64-darwin. aarch64 will require patching.

Ideally, we can get this done upstream. When I originally packaged STAR for NixOS, I first committed some changes upstream to remove hardcoded paths and improve maintainability.
