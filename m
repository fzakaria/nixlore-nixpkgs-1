From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "electron-cash: remove" (partially)
Date: Tue, 24 Jun 2025 22:32:45 +0000
Message-ID: <419708.r2955587884@nixpkgs.nixlore.dev>
In-Reply-To: <419708@nixpkgs.nixlore.dev>
References: <419708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419708#pullrequestreview-2955587884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Enables the PEP517 build process. Calling `python setup.py install` is deprecated and going away.
