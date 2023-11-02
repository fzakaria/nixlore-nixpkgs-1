From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.7.10 -> 2.7.13
Date: Thu, 02 Nov 2023 17:19:48 +0000
Message-ID: <264271.c1791170303@nixpkgs.nixlore.dev>
In-Reply-To: <264271@nixpkgs.nixlore.dev>
References: <264271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264271#issuecomment-1791170303
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to look at the failure on staging-next, probably it suffices to drop llvmPackages_12 there since LLVM 16 is now the default.
