From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sm64ex
Date: Fri, 18 Apr 2025 20:42:32 +0000
Message-ID: <399793.c2816163990@nixpkgs.nixlore.dev>
In-Reply-To: <399793@nixpkgs.nixlore.dev>
References: <399793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399793#issuecomment-2816163990
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure this is caused by [#393386](https://github.com/NixOS/nixpkgs/pull/393386)

Nice discovery. Thank you for the context! I've confirmed your workaround on my end as well, along with several other packages that require SDL. I'm wondering if there should be a tracking issue created.
