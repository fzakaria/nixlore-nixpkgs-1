From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webdataset: disable tests that require network on Darwin
Date: Wed, 07 May 2025 20:47:03 +0000
Message-ID: <405015.c2860310358@nixpkgs.nixlore.dev>
In-Reply-To: <405015@nixpkgs.nixlore.dev>
References: <405015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405015#issuecomment-2860310358
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, thank you. `__darwinAllowLocalNetworking = true` doesn't have a material effect on these tests so it's out.
