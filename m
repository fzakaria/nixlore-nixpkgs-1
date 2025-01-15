From: "yottanami" <yottanami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_playwright-driver_1.47.0_=E2=86=92_1.48.0?=
Date: Wed, 15 Jan 2025 15:51:11 +0000
Message-ID: <348930.c2593296361@nixpkgs.nixlore.dev>
In-Reply-To: <348930@nixpkgs.nixlore.dev>
References: <348930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348930#issuecomment-2593296361
X-GitHub-Login: yottanami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev Thank you for pointing out #349469. I just checked that PR and will check the failed nixpkgs-review packages on my machine to understand the issues.

I'm comfortable merging #349469 first. However, if I'm not wrong, we can merge [this current PR](https://github.com/NixOS/nixpkgs/pull/374064) straight away. It should allow users to benefit from the new version even without headless browser support for now. Then, we can open a follow-up PR to add headless support and address any related failures.

Please let me know if this approach makes sense.
