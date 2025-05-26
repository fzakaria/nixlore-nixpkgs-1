From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: miniaudio: unexported header.
Date: Mon, 26 May 2025 10:40:48 +0000
Message-ID: <410998.c2909268215@nixpkgs.nixlore.dev>
In-Reply-To: <410998@nixpkgs.nixlore.dev>
References: <410998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410998#issuecomment-2909268215
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the way it is because it was just a minimal effort thing to get Tauon to build without enabling `fetchSubmodules` (the miniaudio source package is symlinked into the Tauon source tree at build time instead).
