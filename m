From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: fix build
Date: Mon, 28 Oct 2024 00:16:31 +0000
Message-ID: <351656.c2440238959@nixpkgs.nixlore.dev>
In-Reply-To: <351656@nixpkgs.nixlore.dev>
References: <351656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351656#issuecomment-2440238959
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @Bot-wxt1221, I've been meaning to get into this but I don't have the time.

If you update the package does it still use the wrong version of pytest? I raised an issue on their repo and they told me that the reason the tests weren't running is that they should actually run with `tox` instead of `pytest` directly, can you try that?
