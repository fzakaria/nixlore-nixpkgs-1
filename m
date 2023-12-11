From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Mon, 11 Dec 2023 11:36:40 +0000
Message-ID: <273509.c1849895000@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1849895000
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox ESR, from what I've been told, no longer supports unsigned/sideloaded add-ons, thus Nixpkgs' current behavior is correct. (And this change in behavior was intentional.)
