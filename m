From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Sun, 03 Dec 2023 13:47:24 +0000
Message-ID: <267311.c1837485695@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1837485695
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.aarch64-multiplatform.qt5.full
ofborg build pkgsCross.aarch64-darwin.qt5.qttranslations 
ofborg build pkgsCross.x86_64-darwin.pkgsBuildBuild.qutebrowser-qt5
@ofborg build pkgsCross.gnu64.qt5.full
ofborg build qt5.qttranslations
@ofborg build pkgsCross.aarch64-multiplatform.qutebrowser-qt5
ofborg build pkgsCross.gnu64.qutebrowser-qt5
@ofborg build qutebrowser-qt5
@ofborg build qt5.full
