From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 19:59:06 +0000
Message-ID: <343337.c2364529300@nixpkgs.nixlore.dev>
In-Reply-To: <343337@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#issuecomment-2364529300
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to remove `dart` from `buildFlutterApplication`, since we have this: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix#L206 

But `musicpod` failed to build.
