From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure:`or-tools` on `x86_64-darwin`: "no member named 'aligned_alloc' in the global namespace"
Date: Wed, 06 Dec 2023 00:02:27 +0000
Message-ID: <272156.c1841846914@nixpkgs.nixlore.dev>
In-Reply-To: <272156@nixpkgs.nixlore.dev>
References: <272156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272156#issuecomment-1841846914
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the help- it compiles and all the tests pass with the macOS 11 SDK.

I'll keep this issue open until https://github.com/NixOS/nixpkgs/pull/272247 is merged.
