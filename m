From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Thu, 18 Apr 2024 13:07:56 +0000
Message-ID: <305013.c2063828608@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2063828608
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logs suggest libtiff is needed to build PROJ, which I guess is vendored. Perhaps you could provide proj (and sqlite since it's complainign about that too) out of nixpkgs instead?
