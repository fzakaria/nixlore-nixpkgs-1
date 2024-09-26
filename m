From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.7 -> 0.8.1
Date: Thu, 26 Sep 2024 01:28:43 +0000
Message-ID: <343478.c2375557270@nixpkgs.nixlore.dev>
In-Reply-To: <343478@nixpkgs.nixlore.dev>
References: <343478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343478#issuecomment-2375557270
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy Thank you! Could you try removing `broken = stdenv.isDarwin;` and check if OfBorg successfully builds this package on `darwin-*`?
