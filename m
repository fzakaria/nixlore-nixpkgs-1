From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 29 Oct 2023 13:02:08 +0000
Message-ID: <262469.c1784102487@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1784102487
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diffusers> = 1250 failed, 1296 passed, 1094 skipped, 321 warnings, 29 errors

I added the required inputs and ran the test, and more than half of the tests passed.
Also, not all of the failures were related to huggingface hub.
