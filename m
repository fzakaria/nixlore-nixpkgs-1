From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php83-soap
Date: Fri, 22 Nov 2024 16:54:54 +0000
Message-ID: <358188.c2494267750@nixpkgs.nixlore.dev>
In-Reply-To: <358188@nixpkgs.nixlore.dev>
References: <358188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358188#issuecomment-2494267750
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh shit sorry I think I know what caused, give me a moment.

I guess, the backported `soap` is not as new as the version on master?
