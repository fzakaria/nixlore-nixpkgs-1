From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 12 Jul 2024 16:49:15 +0000
Message-ID: <299622.c2225956050@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2225956050
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, there is another pull request (#318614) that tries to add support for `__structuredAttrs` using a set of helper Bash functions to a series of setup hooks, including the CMake one. The author of that pull request, wolfgangwalther, has different opinions about the implementation detail.

Given that #318614 would require more time to review, we could merge this first, and then they could integrate it into their pull request. How do you think about it?
