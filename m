From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-cjk-serif-static: init at Serif2.003
Date: Sat, 26 Oct 2024 14:23:34 +0000
Message-ID: <351316.c2439600849@nixpkgs.nixlore.dev>
In-Reply-To: <351316@nixpkgs.nixlore.dev>
References: <351316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351316#issuecomment-2439600849
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be preferable to alter the existing `noto-fonts-cjk-serif` package and add a new `static` optional argument defaulting to `false`? A top-level package `noto-fonts-cjk-serif-static` calling the package and setting `static` to `true` would ensure consistency between the static and the variable version of the font if both are installed on the same system.
