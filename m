From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 17:32:26 +0000
Message-ID: <270173.c1826842783@nixpkgs.nixlore.dev>
In-Reply-To: <270173@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#issuecomment-1826842783
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ci is using `make install` as well - https://github.com/osm2pgsql-dev/osm2pgsql/blob/fbdfef855fdcec4983f8063d40250c3896ad673f/.github/workflows/test-install.yml#L76 . It looks like `make install` is the way to go.
