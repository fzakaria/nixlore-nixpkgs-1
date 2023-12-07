From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.18.1 -> 1.18.2
Date: Thu, 07 Dec 2023 13:31:32 +0000
Message-ID: <270085.c1845349251@nixpkgs.nixlore.dev>
In-Reply-To: <270085@nixpkgs.nixlore.dev>
References: <270085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270085#issuecomment-1845349251
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having looked at the tests a bit more let's follow upstream's presubmit setup and disable known-flaky tests with `TEST_IN_CI`. Proposed the change as https://github.com/NixOS/nixpkgs/pull/272685
