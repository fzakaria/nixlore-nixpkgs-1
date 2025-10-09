From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 09 Oct 2025 09:02:08 +0000
Message-ID: <394444.c3384869445@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3384869445
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cmake 3.x is EOL, and the fixes are generally expected to be about as easy as pinning a package to cmake3.

I'd rather run with EOL cmake 3.x for a bit longer, than to not be able to upgrade my system (due to multiple packages no longer building).

Also, if it's easy to pin, why wasn't this done to begin with? Why break something and leave it to others to fix? (Btw, there is no cmake3 or cmake_3 -- that's part the problem.)
