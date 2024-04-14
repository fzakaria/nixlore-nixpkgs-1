From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyrtlsdr: change dependency rtl-sdr -> rtl-sdr-osmocom
Date: Sun, 14 Apr 2024 14:13:53 +0000
Message-ID: <304002.c2054075206@nixpkgs.nixlore.dev>
In-Reply-To: <304002@nixpkgs.nixlore.dev>
References: <304002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304002#issuecomment-2054075206
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My recent experience is with rtl_433 (which I also made a PR for). The v4 hardware didn't work without switching to rtl-sdr-osmocom. Similar to what's described here: [#304002 (comment)](https://github.com/NixOS/nixpkgs/pull/304002#issuecomment-2054058290). I have no strong feelings. I just thought using the lib referenced by the soapyrtlsdr was compelling.

The update is pretty recent, could you try again an see if it works?
https://github.com/NixOS/nixpkgs/pull/300472
