From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Sat, 11 Nov 2023 17:23:30 +0000
Message-ID: <266592.c1806870593@nixpkgs.nixlore.dev>
In-Reply-To: <266592@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#issuecomment-1806870593
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try first if we can simply upgrade the existing rtlsdr to the new osmocom sources. If that works and doesn't cause any breakage with packages using it, then there is no point in keeping two variants of the library around. 
The main upgrades in the library are probably the support of newer dongle versions. 

CC @bjornfor
