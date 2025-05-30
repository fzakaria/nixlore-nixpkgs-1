From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier: Add version test
Date: Fri, 30 May 2025 18:38:35 +0000
Message-ID: <410507.c2923141514@nixpkgs.nixlore.dev>
In-Reply-To: <410507@nixpkgs.nixlore.dev>
References: <410507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410507#issuecomment-2923141514
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you care about prettier, please repackage it using e.g. `buildNpmPackage`: https://github.com/NixOS/nixpkgs/issues/229475
