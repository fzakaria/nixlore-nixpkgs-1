From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sshfs: 2024.4.1 -> 2024.6.0
Date: Sat, 05 Oct 2024 22:03:32 +0000
Message-ID: <339316.c2395209319@nixpkgs.nixlore.dev>
In-Reply-To: <339316@nixpkgs.nixlore.dev>
References: <339316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339316#issuecomment-2395209319
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed a minor `error: attribute 'python-pkcs11' missing` eval failure. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/346746
