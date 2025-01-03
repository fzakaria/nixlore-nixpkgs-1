From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 03:43:30 +0000
Message-ID: <370445.c2568657040@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568657040
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank @emilazy Alright, broke off a good chunk of the packages into separate PRs. Just pulled out the compilers and then the ones from the linked PR and the rebuild count dropped to like 208 (for one platform), I believe.
