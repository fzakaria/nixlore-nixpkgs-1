From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: 8.0.1.0 -> 8.0.2.1
Date: Mon, 26 May 2025 15:36:42 +0000
Message-ID: <411141.r2868785787@nixpkgs.nixlore.dev>
In-Reply-To: <411141@nixpkgs.nixlore.dev>
References: <411141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411141#pullrequestreview-2868785787
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In https://github.com/NixOS/nixpkgs/pull/406298, I had to add a dependency on `polib`. Otherwise, it would crash on launch.
