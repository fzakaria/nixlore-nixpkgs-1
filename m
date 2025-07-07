From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher-unwrapped: 1.2.6 -> 1.2.7
Date: Mon, 07 Jul 2025 10:16:44 +0000
Message-ID: <422875.c3044332589@nixpkgs.nixlore.dev>
In-Reply-To: <422875@nixpkgs.nixlore.dev>
References: <422875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422875#issuecomment-3044332589
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I will mention is that they downgraded pyzstd upstream: https://github.com/Open-Wine-Components/umu-launcher/pull/462. There isn't much of an explanation, but I think they did so due to a test fail, which succeeds with the newer pyzstd version in nixpkgs, so I'm not sure what's going on.
