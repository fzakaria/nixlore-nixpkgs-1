From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sun, 26 May 2024 01:22:53 +0000
Message-ID: <296615.r2079317037@nixpkgs.nixlore.dev>
In-Reply-To: <296615@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#pullrequestreview-2079317037
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Just realized that tests are not collected because they are not shipped in the Pypi distribution... What is considered best practice in that case? Fetching from GitHub to get the tests or fetching from Pypi to get the official release?

Please fetch the source from GitHub.
