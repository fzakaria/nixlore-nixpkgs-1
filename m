From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{mwcli,para}: drop (unmaintained)
Date: Sat, 01 Mar 2025 21:14:53 +0000
Message-ID: <386111.c2692423103@nixpkgs.nixlore.dev>
In-Reply-To: <386111@nixpkgs.nixlore.dev>
References: <386111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386111#issuecomment-2692423103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... [mwxml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/mwcli/default.nix) is a consumer of `para` and `mwcli` and it still looks maintained.
I guess that we should keep those dependencies then.
