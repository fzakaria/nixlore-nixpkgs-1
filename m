From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] emacs: 29.2 -> 29.3
Date: Wed, 27 Mar 2024 16:42:37 +0000
Message-ID: <299531.r1963904660@nixpkgs.nixlore.dev>
In-Reply-To: <299531@nixpkgs.nixlore.dev>
References: <299531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299531#pullrequestreview-1963904660
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The related CVEs are listed [here][1].

https://github.com/NixOS/nixpkgs/pull/298699 also contains fixes for these CVEs and is in a similar situation.

CC @vcunat



---

BTW, I find that actually https://github.com/NixOS/nixpkgs/pull/298664 can be backported to `release-23.11`.  I wrongly backported it to `staging-23.11`.  Since it contains security fixes, how can we improve this?


[1]: https://www.openwall.com/lists/oss-security/2024/03/25/2
