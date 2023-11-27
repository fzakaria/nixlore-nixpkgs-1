From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.approvaltests: 10.0.0 -> 10.1.0
Date: Mon, 27 Nov 2023 01:47:00 +0000
Message-ID: <270313.c1827005681@nixpkgs.nixlore.dev>
In-Reply-To: <270313@nixpkgs.nixlore.dev>
References: <270313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270313#issuecomment-1827005681
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270313` at 162c41e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python310Packages.approval-utilities
- python310Packages.approvaltests
- python310Packages.robotframework-selenium2library
- python310Packages.robotframework-seleniumlibrary
- python311Packages.approval-utilities
- python311Packages.approvaltests
- python311Packages.robotframework-selenium2library
- python311Packages.robotframework-seleniumlibrary

--------

Result of `nixpkgs-review pr 270313` at 162c41e8 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.robotframework-selenium2library
- python310Packages.robotframework-seleniumlibrary <https://gist.github.com/natsukium/61d6203acb9c9e49c7218cc04f7fc05b>
- python311Packages.robotframework-selenium2library
- python311Packages.robotframework-seleniumlibrary <https://gist.github.com/natsukium/d88b2a3fd3869a08391a3557bdac9bf5>

  4 packages built successfully:

- python310Packages.approval-utilities
- python310Packages.approvaltests
- python311Packages.approval-utilities
- python311Packages.approvaltests
