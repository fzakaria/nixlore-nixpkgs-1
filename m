From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Tue, 25 Jun 2024 08:15:17 +0000
Message-ID: <318913.c2188264611@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2188264611
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you very much. I'm going to use l/strace to figure out from where nextcloud-occ has been calling the library with the missing symbol.

could you figure it out? having the same issue.
