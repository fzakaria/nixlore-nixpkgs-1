From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Sun, 18 Feb 2024 21:24:25 +0000
Message-ID: <273509.c1951449321@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1951449321
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of currently the way to use it is to override the browser derivation itself, then build the wrapper with it. However, this is unintuitive, so I'm going to open a PR that lets you override those values on the wrapper instead, and it will override the browser.
