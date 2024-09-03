From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xsltproc` from `libxslt` produces broken man pages from docbook files
Date: Tue, 03 Sep 2024 06:25:47 +0000
Message-ID: <339078.c2325697296@nixpkgs.nixlore.dev>
In-Reply-To: <339078@nixpkgs.nixlore.dev>
References: <339078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339078#issuecomment-2325697296
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If  the problem is with the stylesheet, same as the other issue, then the package to fix would `docbook-xsl-ns` (currently maintainerless). Though IIRC the stylesheet was the same as other distros, so :shrug:
