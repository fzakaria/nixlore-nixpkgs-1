From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 30 Mar 2025 03:03:08 +0000
Message-ID: <369283.c2764357077@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2764357077
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure to fix or disable the broken packages before going for the merge.

Here is the thing. Since the broken packages is due to the upstream changing their content (and thus their hash), if we can mark the package is broken, we can update its hash to unbroken it. So we can do nothing more about it --- we can always make sure the package is latest before merge but they are going to be broken, soon or later, when the upstream updates the package content
