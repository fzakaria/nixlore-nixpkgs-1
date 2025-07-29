From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Tue, 29 Jul 2025 19:16:37 +0000
Message-ID: <357220.r3068861291@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#pullrequestreview-3068861291
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! But I would add test suite to create a HelloAndroid app then build it, and run it to check if adb logcat can successfully connect and find the "hello" log, for instance!

Reviewed-by: hadilq <hadilq@users.noreply.github.com>
