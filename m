From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: backport upstream memory safety fix
Date: Mon, 07 Jul 2025 17:34:24 +0000
Message-ID: <423179.c3046021303@nixpkgs.nixlore.dev>
In-Reply-To: <423179@nixpkgs.nixlore.dev>
References: <423179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423179#issuecomment-3046021303
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed `gettext` `pkgsMusl.gettext` `perl540Packages.Po4a` `pkgsMusl.perl540Packages.Po4a` all build. With the patch being recognized upstream, this looks good to me.
