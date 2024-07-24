From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-collabora: init at 24.04.5-4
Date: Wed, 24 Jul 2024 10:28:17 +0000
Message-ID: <329525.c2247539245@nixpkgs.nixlore.dev>
In-Reply-To: <329525@nixpkgs.nixlore.dev>
References: <329525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329525#issuecomment-2247539245
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the proper fix is supposed to be something like libreoffice-variants at the top-level as a package set with the variants then inherited from there, but this can be done separately…
