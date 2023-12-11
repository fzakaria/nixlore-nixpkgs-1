From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Mon, 11 Dec 2023 12:35:04 +0000
Message-ID: <273509.c1849993252@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1849993252
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming what I've been told about ESR requiring signing now is correct, it already has those values (`allowAddonSideload = false`, `requireSigning = true`) set, as they are the default. If ESR is supposed to have signing off, I can fix that, but either way you'll need to override ESR to make it compatible.
