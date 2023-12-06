From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: ignore bundle deps when calculating files to install
Date: Wed, 06 Dec 2023 15:46:25 +0000
Message-ID: <272350.c1843162422@nixpkgs.nixlore.dev>
In-Reply-To: <272350@nixpkgs.nixlore.dev>
References: <272350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272350#issuecomment-1843162422
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split out the extra change for missing `bin`/`man` keys in `package.json` to #272495 since it's not really related to this
