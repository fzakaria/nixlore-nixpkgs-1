From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Thu, 29 Feb 2024 00:20:27 +0000
Message-ID: <291745.c1970154265@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-1970154265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we patch https://github.com/gyunaev/birdtray/blob/00110c50398cbae4d6da4521ccbf5d7166eac670/src/utils.cpp#L207? Replace the path with `lib.getExe pkgs.thunderbird`.
