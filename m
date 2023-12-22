From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{16,17,git}: reenable LLVMgold plugin
Date: Fri, 22 Dec 2023 13:27:36 +0000
Message-ID: <273788.r1794482844@nixpkgs.nixlore.dev>
In-Reply-To: <273788@nixpkgs.nixlore.dev>
References: <273788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273788#pullrequestreview-1794482844
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks good to me.

I built clang-17 with this change and it fixes thinlto.

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
