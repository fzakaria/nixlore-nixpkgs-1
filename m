From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stellarium 23.3 reports its version as 80.3
Date: Tue, 07 Nov 2023 18:24:31 +0000
Message-ID: <266112.c1799427396@nixpkgs.nixlore.dev>
In-Reply-To: <266112@nixpkgs.nixlore.dev>
References: <266112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266112#issuecomment-1799427396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably export `SOURCE_DATE_EPOCH` with a timestamp in 2023 (instead of 1980) in `preConfigure`?
