From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.typeguard: cleanup & 4.3.0 -> 4.4.1
Date: Fri, 13 Dec 2024 19:45:04 +0000
Message-ID: <364453.c2542164584@nixpkgs.nixlore.dev>
In-Reply-To: <364453@nixpkgs.nixlore.dev>
References: <364453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364453#issuecomment-2542164584
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were a lot of build failures because of darwin sandbox (e.g. I cannot rebuild `python311Packages.elgato` from master because of `PermissionError: [Errno 1] Operation not permitted`), so I decided to not run nixpkgs-review. Anyway, this is ready for the review
