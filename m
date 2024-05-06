From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direct links to tarballs from www.kernel.org are broken (e.g. keyutils-1.6.3.tar.gz)
Date: Mon, 06 May 2024 04:06:46 +0000
Message-ID: <309194.c2095163217@nixpkgs.nixlore.dev>
In-Reply-To: <309194@nixpkgs.nixlore.dev>
References: <309194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309194#issuecomment-2095163217
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream got back to me,

> Yes, this is a temporary measure to combat a denial of service by
> Tencent. They have an aggressive bot that is crawling snapshot URLs from
> thousands of IPs, using generic user-agent headers.
> 
> We will have a more fine-tuned block in place on Monday.

So it was intentional, and presumably this should be resolved sometime today. :)
