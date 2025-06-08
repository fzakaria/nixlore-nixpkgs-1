From: "pr2502" <pr2502@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: granian asginl dumped core while starting paperless
Date: Sun, 08 Jun 2025 09:39:28 +0000
Message-ID: <414214.c2953825488@nixpkgs.nixlore.dev>
In-Reply-To: <414214@nixpkgs.nixlore.dev>
References: <414214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414214#issuecomment-2953825488
X-GitHub-Login: pr2502
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw i didn't see the issue being tied to granian. for me the crash as described in the issue report happened immediately after upgrading paperless to 2.16.2 (nixpkgs `c2a03962b8e24e669fb37b7df10e7c79531ff1a4`), the service was restart looping forever and web was never accessible. reverting paperless to 2.15.3 (nixpkgs `3730d8a308f94996a9ba7c7138ede69c1b9ac4ae`, which i used previously) and restoring data from backup resolved the issue, and 2.15.3 was already using granian
