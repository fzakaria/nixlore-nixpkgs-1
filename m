From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel regression: keyboard issue with 6.6.13 and higher
Date: Thu, 15 Feb 2024 19:00:41 +0000
Message-ID: <286044.c1946980858@nixpkgs.nixlore.dev>
In-Reply-To: <286044@nixpkgs.nixlore.dev>
References: <286044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286044#issuecomment-1946980858
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoyingly, the offending change seems to have been backported to `6.1.74-xanmod1` (`linuxKernel.packages.linux_xanmod`) as well. I'll run mainline as suggested by bburdette.
