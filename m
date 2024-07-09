From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jaconv: disable tests for python 3.12
Date: Tue, 09 Jul 2024 02:40:52 +0000
Message-ID: <325680.r2164796554@nixpkgs.nixlore.dev>
In-Reply-To: <325680@nixpkgs.nixlore.dev>
References: <325680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325680#pullrequestreview-2164796554
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pynose` violates the license and will be removed. https://github.com/NixOS/nixpkgs/pull/325669
If you need `nose` for testing, please disable tests in 3.12.
