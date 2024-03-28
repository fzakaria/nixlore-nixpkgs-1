From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.4.3 -> 0.5.0
Date: Thu, 28 Mar 2024 13:59:30 +0000
Message-ID: <299629.r1966310840@nixpkgs.nixlore.dev>
In-Reply-To: <299629@nixpkgs.nixlore.dev>
References: <299629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299629#pullrequestreview-1966310840
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding `darwin.apple_sdk.frameworks.SystemConfiguration` to the Darwin build inputs should fix the build error on MacOS.
