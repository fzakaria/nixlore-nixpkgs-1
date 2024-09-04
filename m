From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: Fix build on aarch64-linux
Date: Wed, 04 Sep 2024 01:25:24 +0000
Message-ID: <339369.c2327729504@nixpkgs.nixlore.dev>
In-Reply-To: <339369@nixpkgs.nixlore.dev>
References: <339369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339369#issuecomment-2327729504
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Clang unconditionally here seems like a good idea, if it works correctly on Linux.
