From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Sun, 08 Sep 2024 00:11:49 +0000
Message-ID: <340088.c2336489338@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2336489338
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failures in https://github.com/NixOS/nixpkgs/issues/340087#issuecomment-2334830046 don’t seem like OOM to me. But it feels like a weird test failure to be flaky in the first place, so who knows what’s really going on there.
