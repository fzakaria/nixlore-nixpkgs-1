From: "judemille" <judemille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Mon, 11 Dec 2023 03:09:26 +0000
Message-ID: <272954.c1849255250@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#issuecomment-1849255250
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the `tmuxPlugins.mkDerivation` deprecation attribute was removed, since it prevented building the entire attribute set, and nothing inside `tmuxPlugins` uses it anymore.
