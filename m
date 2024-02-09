From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport staging-23.11] python311: 3.11.6 -> 3.11.8
Date: Fri, 09 Feb 2024 08:08:28 +0000
Message-ID: <273802.c1935491620@nixpkgs.nixlore.dev>
In-Reply-To: <273802@nixpkgs.nixlore.dev>
References: <273802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273802#issuecomment-1935491620
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 looking at [description](https://github.com/python/cpython/issues/113659) of that security bug and considering past experience with python's patch-version updates, I think I'd rather wait with this after it gets through `staging-next`.
