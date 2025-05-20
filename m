From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Tue, 20 May 2025 22:47:08 +0000
Message-ID: <406716.c2895997632@nixpkgs.nixlore.dev>
In-Reply-To: <406716@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#issuecomment-2895997632
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, everything been merged. The only concern is ATen might use composable kernel from third_party rather than from a package. This PR removes hardcoded cmake search path entirely.
