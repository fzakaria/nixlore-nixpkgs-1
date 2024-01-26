From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: bind to earlier python-kasa version
Date: Fri, 26 Jan 2024 13:41:45 +0000
Message-ID: <283942.c1912088027@nixpkgs.nixlore.dev>
In-Reply-To: <283942@nixpkgs.nixlore.dev>
References: <283942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283942#issuecomment-1912088027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a typo in our python-kasa package, that resulted in the tplink component tests not being run. We should now be able to catch these issues, if the test coverage is good.

Thanks for the fix!
