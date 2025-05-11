From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Sun, 11 May 2025 21:25:09 +0000
Message-ID: <403126.c2870205184@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#issuecomment-2870205184
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, building from source is preferred (`fetchFromGitHub` on https://github.com/lincolnloop/python-qrcode) as is removing `with lib`. The documentation was just updated yesterday to say that building from source is preferred to fetching from pypi.
