From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 14 Jan 2025 23:41:28 +0000
Message-ID: <368739.c2591325429@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2591325429
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let too many failed builds accumulate in `/tmp` and now I know that some Linux kernel builds in Nixpkgs (if done locally) need more than 15GiB of `/tmp` space. (But yeah, this is «trying to run the tests on staging», if you update your system from a revision where NixOS tests have passed on Hydra, kernel comes from binary cache)
