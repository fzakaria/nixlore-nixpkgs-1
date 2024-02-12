From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prevent VLC from segfaulting
Date: Mon, 12 Feb 2024 19:05:11 +0000
Message-ID: <287016.c1939359880@nixpkgs.nixlore.dev>
In-Reply-To: <287016@nixpkgs.nixlore.dev>
References: <287016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287016#issuecomment-1939359880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this even still required? I just updated my system to latest unstable and I'm no longer running into this crash.

I can't reproduce this. I suspect this is an Nvidia issue or related to the dated hardware acceleration libraries vaapiVdpau, libvdpau-va-gl which didn't receive code changes in 12 and 8 years.
