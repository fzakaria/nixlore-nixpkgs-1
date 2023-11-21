From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] convos: 7.02 -> 8.05
Date: Tue, 21 Nov 2023 15:34:56 +0000
Message-ID: <262104.c1821159674@nixpkgs.nixlore.dev>
In-Reply-To: <262104@nixpkgs.nixlore.dev>
References: <262104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262104#issuecomment-1821159674
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep it won't run without the new Mojo:

```
[nix-shell:~/.cache/nixpkgs-review/rev-d72fb53fad3f4486956170e37720fbce614b2d48-1]$ results/convos/bin/convos daemon

CORE
  Name                           Required   Installed
  perl                           5.020      v5.38.0
  YAML::XS                       0.88       0.88
  Unicode::UTF8                  0.62       0.62
  Time::Piece                    1.20       1.3401
  Text::Markdown::Hoedown        1.03       1.03
  Syntax::Keyword::Try           0.29       0.29
  Parse::IRC                     1.22       1.22
  Mojolicious::Plugin::Syslog    0.06       0.06
  Mojolicious::Plugin::OpenAPI   5.09       5.09
  Mojolicious                    9.35                  You have version 9.34
  Module::Install                1.10       1.21
  LinkEmbedder                   1.20       1.20
  IRC::Utils                     0.12       0.12
  IO::Socket::SSL                2.009      2.083
  HTTP::AcceptLanguage           0.02       0.02
  Future::AsyncAwait             0.66       0.66
  File::ReadBackwards            1.06       1.06
  File::HomeDir                  1.00       1.006
  Crypt::Passphrase::Bcrypt      0.007      0.007
  Crypt::Passphrase::Argon2      0.009      0.009
  Crypt::Passphrase              0.016      0.016
  Convos                         8.05       8.05


It is not possible to start Convos at this point, since there
are some missing dependencies that need to be installed.

```
