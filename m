From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Mon, 06 Oct 2025 12:16:56 +0000
Message-ID: <409010.c3371356551@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-3371356551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now pushed [this](https://github.com/NixOS/nixpkgs/compare/3a64d1ff0f5e3478aa6649396bddec10d94f943e..3b1e78c02ea72d48307da69fcc485c61583f8941) to change it to just supporting `hashedMirrors` customisation, along with some other minor fixes. The subsequent force push is for rebasing after conflicts with https://github.com/NixOS/nixpkgs/pull/445592, since I also added a test case.
