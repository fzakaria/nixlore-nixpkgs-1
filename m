From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlwt: Remove nose dependency
Date: Fri, 26 Jul 2024 17:56:20 +0000
Message-ID: <330217.r2202431845@nixpkgs.nixlore.dev>
In-Reply-To: <330217@nixpkgs.nixlore.dev>
References: <330217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330217#pullrequestreview-2202431845
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I think you can remove the `pythonOlder` as we don’t have any versions remotely that old.

Since the repository is archived and there are [some miscellaneous fix commits](https://github.com/python-excel/xlwt/compare/1.3.0...master)  (including removing nose) on GitHub postdating the final tag, maybe we should consider pinning the final commit?
