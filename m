From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zap-chip: split GUI off into zap-chip-gui
Date: Sat, 09 Nov 2024 19:34:51 +0000
Message-ID: <354249.c2466421902@nixpkgs.nixlore.dev>
In-Reply-To: <354249@nixpkgs.nixlore.dev>
References: <354249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354249#issuecomment-2466421902
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is awesome and works very fine !
Ideally there would be two top level aliases/packages, one for the gui (which does not work I just noticed, but that's for another day)  which only provides $out/bin/zap, and one for the cli which does not depend on electron and only provides $out/bin/zap-cli
could you do that ?

(also the formatter is not happy)
