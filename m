From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 0.51.0 -> 0.52.2
Date: Thu, 05 Jun 2025 21:24:39 +0000
Message-ID: <413651.c2946334901@nixpkgs.nixlore.dev>
In-Reply-To: <413651@nixpkgs.nixlore.dev>
References: <413651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413651#issuecomment-2946334901
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures on Darwin are due to a problem with the latest `faketime` release, see #414065
