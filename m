From: "davychhouk" <davychhouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.duckduckgo-search
Date: Tue, 11 Feb 2025 05:39:36 +0000
Message-ID: <380636.c2649841973@nixpkgs.nixlore.dev>
In-Reply-To: <380636@nixpkgs.nixlore.dev>
References: <380636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380636#issuecomment-2649841973
X-GitHub-Login: davychhouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue too and it seems like there is something wrong with the new version of `open-webui` (v0.5.9) build.
Disabled `open-webui` and rebuild and everything seems okay and this problem went away. 

Not sure how to fix this, hopefully it's fixed in `open-webui` package soon.
