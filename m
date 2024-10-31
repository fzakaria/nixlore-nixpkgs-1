From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox WASM stuff does not build with LLVM 19
Date: Thu, 31 Oct 2024 22:31:31 +0000
Message-ID: <352724.c2450957938@nixpkgs.nixlore.dev>
In-Reply-To: <352724@nixpkgs.nixlore.dev>
References: <352724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352724#issuecomment-2450957938
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a relevant‐looking upstream issue: https://bugzilla.mozilla.org/show_bug.cgi?id=1905251. Will try the patch.

Edit: Except it was backed out as having been fixed upstream months ago without any elaboration? So, uh, maybe we need to hunt for LLVM patches instead.
