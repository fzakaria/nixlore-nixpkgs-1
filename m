From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Tue, 19 Mar 2024 15:45:24 +0000
Message-ID: <296615.c2007536497@nixpkgs.nixlore.dev>
In-Reply-To: <296615@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#issuecomment-2007536497
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that tests are not collected because they are not shipped in the Pypi distribution... What is considered best practice in that case? Fetching from GitHub to get the tests or fetching from Pypi to get the official release?
