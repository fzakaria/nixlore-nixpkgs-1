From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2024.04.1+748 -> 2024.04.2.764
Date: Wed, 03 Jul 2024 19:39:36 +0000
Message-ID: <324153.c2207062345@nixpkgs.nixlore.dev>
In-Reply-To: <324153@nixpkgs.nixlore.dev>
References: <324153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324153#issuecomment-2207062345
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it works without setting any env vars (NixOS, Gnome), so maybe that depends on your GUI? I don't know if there would be any negative consequence of setting `QT_XCB_GL_INTEGRATION=none`. Some more input is appreciated. 

Also if anyone wants to try to fix visual mode in the rmd/qmd editor, please go ahead :)
