From: "puyral" <puyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 04 Dec 2024 13:50:26 +0000
Message-ID: <361006.c2517462059@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2517462059
X-GitHub-Login: puyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with what looks to me to be the same error log.

Doubling the number of available open file didn't resolve it (so I either failed at that, or the sandboxing does something)

The last working commit for me predates 24.11 and is 6f6076c37180ea3a916f84928cf3a714c5207a30 .
