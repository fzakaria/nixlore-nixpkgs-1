From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.import-expression: mark >=3.12 python versions as broken
Date: Fri, 31 May 2024 23:29:09 +0000
Message-ID: <315235.c2143110633@nixpkgs.nixlore.dev>
In-Reply-To: <315235@nixpkgs.nixlore.dev>
References: <315235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315235#issuecomment-2143110633
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2.0.0 is out, does that fix it?

It does fix it but it breaks a dependent (python3Packages.jishaku) by a requirements constraint and there has yet to be a new release.
