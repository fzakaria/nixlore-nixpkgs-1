From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: remove hardcoded paths in desktop file
Date: Sat, 13 Jul 2024 08:36:42 +0000
Message-ID: <326688.c2226823291@nixpkgs.nixlore.dev>
In-Reply-To: <326688@nixpkgs.nixlore.dev>
References: <326688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326688#issuecomment-2226823291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolute paths are not ideal but the project also [incorrectly concatenates paths](https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path), which should be fixed upstream.
