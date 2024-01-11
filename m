From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Thu, 11 Jan 2024 19:48:03 +0000
Message-ID: <269015.c1887857990@nixpkgs.nixlore.dev>
In-Reply-To: <269015@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#issuecomment-1887857990
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269015` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift-format (swiftPackages.swift-format)

  5 packages built:

- swift (swiftPackages.swift)
- swift.man (swiftPackages.swift.man)
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftpm (swiftPackages.swiftpm)
