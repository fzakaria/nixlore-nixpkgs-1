From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb: Cleanups and fix cross compilation.
Date: Mon, 18 Mar 2024 01:56:53 +0000
Message-ID: <285792.c2002741569@nixpkgs.nixlore.dev>
In-Reply-To: <285792@nixpkgs.nixlore.dev>
References: <285792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285792#issuecomment-2002741569
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/285792/commits/9bfa405ab4494e6e23e8645ff98156132d3f6629#diff-c8f7d7dafa6dcfe82a8fb59c59ecc28e5c4da89470bba85aaecc62d4c3c088b9R147

@ElvishJerricco This breaks aarch64-darwin. Can we restrict this to linux?
