From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix update providers script and update aws terraform provider to prove it works
Date: Wed, 07 May 2025 23:53:58 +0000
Message-ID: <405081.c2860846108@nixpkgs.nixlore.dev>
In-Reply-To: <405081@nixpkgs.nixlore.dev>
References: <405081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405081#issuecomment-2860846108
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could a solution be to check: ...

Sure, that sounds fine.

> I do find it odd that there are unstable providers in nixpkgs. Do you maybe know what was the reason for proxmox to be bumped to unstable?

https://github.com/NixOS/nixpkgs/pull/382936 for proxmox. IIRC there has been a couple of other providers that were basically stuck on pre-release versions like 0.0.1-beta for a quite while or the stable version used an ancient version of go so it wasn't practical to package.
