From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Mon, 14 Apr 2025 05:49:54 +0000
Message-ID: <396295.c2800541329@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-2800541329
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, they might do something mighty strange upstream to make .so files work? Maybe check with `file` what these files actually are, just to make sure the didn't just rename .dylib to .so to not have to change some other code?
