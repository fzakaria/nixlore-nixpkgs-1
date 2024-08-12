From: "atbarry" <atbarry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: airshipper not launching
Date: Mon, 12 Aug 2024 01:05:27 +0000
Message-ID: <325248.c2282968077@nixpkgs.nixlore.dev>
In-Reply-To: <325248@nixpkgs.nixlore.dev>
References: <325248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325248#issuecomment-2282968077
X-GitHub-Login: atbarry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and it appears to only run on x11 currently.
`WINIT_UNIX_BACKEND=x11 airshipper`
allowed it to run albeit with a bunch of warning messages
