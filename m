From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Mon, 17 Feb 2025 15:23:35 +0000
Message-ID: <345652.c2663431941@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2663431941
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've learned from another PR that I should use `runTest` instead of `handleTest` and I guess since this module is limited to `x86_64-linux`, that I should "pin" it using `runTestOn ["x86_64-linux"]`!?

I've also noticed that `jsvc` was using Java 21 which is now also fixed.
