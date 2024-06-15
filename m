From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-pgrx
Date: Sat, 15 Jun 2024 22:11:19 +0000
Message-ID: <320131.c2170942248@nixpkgs.nixlore.dev>
In-Reply-To: <320131@nixpkgs.nixlore.dev>
References: <320131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320131#issuecomment-2170942248
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its most likely a version issue.
Cargo pgrx is very version sensitive. Every minor upgrade is breaking. Ive been waiting for 1.0 to try to make the upgrade in nixpkgs otherwise we have to add and maitain every minor version.
You cam try with a different version is you want and that might solve your problem.
Sorry for not having a better solution than this unfortunately.
