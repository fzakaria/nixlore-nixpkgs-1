From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 02:56:51 +0000
Message-ID: <338281.c2319759421@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319759421
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stepping down to `apple_sdk_11_0` doesn't work since `Code-Hex/vz` seems to be trying to use some classes and methods only available in newer Xcode versions.

Might need to get a newer version of Xcode into Nix?
