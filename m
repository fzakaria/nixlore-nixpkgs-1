From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qt6 quick projects by also linking missing metatypes jsons
Date: Fri, 10 Apr 2026 16:10:32 +0000
Message-ID: <298345.c4225128081@nixpkgs.nixlore.dev>
In-Reply-To: <298345@nixpkgs.nixlore.dev>
References: <298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298345#issuecomment-4225128081
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this during configuration:

  /nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find Scrt1.o: No such file or directory
  /nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
