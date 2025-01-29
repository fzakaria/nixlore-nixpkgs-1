From: "bemyak" <bemyak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Wed, 29 Jan 2025 11:46:47 +0000
Message-ID: <376285.c2621421667@nixpkgs.nixlore.dev>
In-Reply-To: <376285@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#issuecomment-2621421667
X-GitHub-Login: bemyak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prisma version 6.3.0 is released. Hashes are:
* prisma
   * github `sha256-Buu+E0xxjcrPOyEHkQTp7IVS9kymmR1PTegeOXxb2PA=` 
   * pnpm deps `sha256-rAEUkk3uWVuUDrSRz6d2Ewr3vi4rzYmO0yLTCl21qZ4==`
* prisma-engines
   * github `sha256-gQLDskabTaNk19BJi9Kv4TiEfVck2QZ7xdhopt5KH6M=`
   * cargo deps `sha256-GLOGivOH8psE5/M5kYakh9Cab4Xe5Q8isY1c6YDyAB8=`

But, unfortunately, test still fail with the same `MODULE_NOT_FOUND @prisma/engines-version` error. Not sure how to fix it.

The package itself is working correctly though.
