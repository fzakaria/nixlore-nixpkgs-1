From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visp: fix unsupported -mfpu on darwin
Date: Sun, 04 May 2025 13:00:49 +0000
Message-ID: <403603.c2849206683@nixpkgs.nixlore.dev>
In-Reply-To: <403603@nixpkgs.nixlore.dev>
References: <403603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403603#issuecomment-2849206683
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a user, I'd rather know that a package is broken in advance (half of the test suite segfaults so I assume it's broken) than try to run it and learn then. If these segfaults are legit issues, I'd suggest to mark the platform broken instead of disabling tests.
