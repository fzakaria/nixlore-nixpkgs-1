From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiohappyeyeballs: sphinx-autobuild is unneeded
Date: Mon, 13 Jan 2025 10:33:10 +0000
Message-ID: <373260.c2586737534@nixpkgs.nixlore.dev>
In-Reply-To: <373260@nixpkgs.nixlore.dev>
References: <373260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373260#issuecomment-2586737534
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt alot of things like gui packages try to be compiled, probably something with it pulled via `checkInputs` (in python often `checkInputs` pulls half of `pythonPackages.*`)
