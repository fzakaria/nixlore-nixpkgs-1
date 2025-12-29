From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Support mounting images with more than 16 layers (#392421)
Date: Mon, 29 Dec 2025 12:22:22 +0000
Message-ID: <392422.c3696381718@nixpkgs.nixlore.dev>
In-Reply-To: <392422@nixpkgs.nixlore.dev>
References: <392422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392422#issuecomment-3696381718
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maxLayers = 16;` is a possible workaround if you are building the underlying image with nix, but of course a proper solution would be nice.
