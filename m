From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Wed, 19 Feb 2025 10:29:53 +0000
Message-ID: <381276.c2668212185@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2668212185
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arunoruto I tested the package on arm64-darwin, and it works as expected. Could you please add support for the macOS platform as well? This enhancement would help broaden the package’s compatibility for macOS users.
> 
> Thanks for your work on this!

I just added darwin as supported platforms (both arm and x86). While linux arm isn't officially supported, I added it and maybe someone can test it?

@ngn999 could you make a `nixpkgs-review` with a Mac and post the results here?
