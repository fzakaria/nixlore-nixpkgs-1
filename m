From: "manyinsects" <manyinsects@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyroam-connect-desktop: init at 1.3.5
Date: Mon, 21 Oct 2024 13:21:54 +0000
Message-ID: <348785.c2426670007@nixpkgs.nixlore.dev>
In-Reply-To: <348785@nixpkgs.nixlore.dev>
References: <348785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348785#issuecomment-2426670007
X-GitHub-Login: manyinsects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the package to properly provide the `easyroam_connect_desktop` bin file, and to use `wrapGAppsHook`. Also, the version I initially packaged was already out-of-date, so I updated it to the latest upstream one.
