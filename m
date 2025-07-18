From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Fri, 18 Jul 2025 07:43:39 +0000
Message-ID: <420888.c3087955807@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3087955807
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thomas Watson ***@***.***> writes:

> Regarding my earlier comment, the point is that  some NixOS code will always be needed to glue the boot components together and stick them in the right place, and that code is unlikely to live in Nixpkgs proper. Without that code, having m1n1 and u-boot available doesn’t mean much. Using the Asahi kernel is also mostly possible without that code.

Why can't we have the m1n1/u-boot code in Nixpkgs?
We have modules for plenty of other bootloaders.
