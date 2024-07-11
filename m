From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.doc8: fix build by pinning docutils to 0.20.x
Date: Thu, 11 Jul 2024 12:00:21 +0000
Message-ID: <326279.r2171694462@nixpkgs.nixlore.dev>
In-Reply-To: <326279@nixpkgs.nixlore.dev>
References: <326279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326279#pullrequestreview-2171694462
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We cannot allow such a versioned package to be propagated because it will cause a conflict.
