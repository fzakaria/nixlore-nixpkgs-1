From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyrtlsdr: change dependency rtl-sdr -> rtl-sdr-osmocom
Date: Sun, 14 Apr 2024 13:13:49 +0000
Message-ID: <304002.c2054058290@nixpkgs.nixlore.dev>
In-Reply-To: <304002@nixpkgs.nixlore.dev>
References: <304002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304002#issuecomment-2054058290
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of rtl-sdr supports the rtl-sdr v4 as well, I don't think that it's worth to deviate from the default rtl-sdr package just because they link to the official repo. The current fork provides the same functionality, plus more.
