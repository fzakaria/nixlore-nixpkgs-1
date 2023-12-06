From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 20:58:48 +0000
Message-ID: <272532.c1843680952@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843680952
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adjusted the documentation to use `writeText` (which it used to be before https://github.com/NixOS/nixpkgs/pull/153147)
