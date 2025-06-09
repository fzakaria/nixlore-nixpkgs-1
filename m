From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: Fix type of args option
Date: Mon, 09 Jun 2025 17:52:44 +0000
Message-ID: <413029.c2956514745@nixpkgs.nixlore.dev>
In-Reply-To: <413029@nixpkgs.nixlore.dev>
References: <413029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413029#issuecomment-2956514745
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah oops. I misread something and it's actually under `ctr image pull`...

Would be nice if we had a `lib.types.GNUCommandLineArgs`, but then again `lib.types.GNUCommandLineArgs` is not actually used that much in nixpkgs.

Thanks for the sharp eye
