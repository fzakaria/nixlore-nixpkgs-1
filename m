From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goto: 2.1.0-unstable-2020-11-15 -> 2.0.0-unstable-2020-11-15
Date: Sun, 01 Jun 2025 19:06:22 +0000
Message-ID: <410544.c2927713145@nixpkgs.nixlore.dev>
In-Reply-To: <410544@nixpkgs.nixlore.dev>
References: <410544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410544#issuecomment-2927713145
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bmrips please consider adding a comment to disable r-ryantm for this package. It hasn't been updated upstream in 5 years, and probably won't be anytime soon - so we can avoid this false change of the version number.

For this purpose, I created this PR to remove the updatescript altogether: #406964.
