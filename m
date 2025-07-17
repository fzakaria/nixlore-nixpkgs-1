From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-newt: 1.2.1 -> 1.3.0
Date: Thu, 17 Jul 2025 11:22:47 +0000
Message-ID: <424397.c3083685747@nixpkgs.nixlore.dev>
In-Reply-To: <424397@nixpkgs.nixlore.dev>
References: <424397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424397#issuecomment-3083685747
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like i jumped the gun a bit testing this, 1.3.0 gives a (harmless) error: `ERROR: 2025/07/17 12:49:24 Error checking for updates: invalid current version: invalid major version: ersion_1`. Fixed this in https://github.com/NixOS/nixpkgs/pull/426070
