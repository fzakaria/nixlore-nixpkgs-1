From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Mon, 17 Mar 2025 08:21:09 +0000
Message-ID: <375730.c2728552245@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2728552245
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that's why. We should probably backport 570.124 since it's a production release (non beta) from Nvidia. @schiffy91 posted the override above which would let you use that version
