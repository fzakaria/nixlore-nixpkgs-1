From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Wed, 17 Apr 2024 17:10:00 +0000
Message-ID: <300682.c2061792045@nixpkgs.nixlore.dev>
In-Reply-To: <300682@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#issuecomment-2061792045
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't forget to create 2 commits:

* one for your NixOS package: `linuxPackages.hid-fanatecff: init at 0.1.0`
* one for your NixOS module: `nixos/hid-fanatecff: init module`

Otherwise the ofborg CI won't build your package in your PR: https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building
