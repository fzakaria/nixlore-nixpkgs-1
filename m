From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/meson: explicitly use ambiant CMake during cross compilation
Date: Sat, 11 May 2024 11:08:33 +0000
Message-ID: <310453.c2105679697@nixpkgs.nixlore.dev>
In-Reply-To: <310453@nixpkgs.nixlore.dev>
References: <310453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310453#issuecomment-2105679697
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, this is for finding dependencies, so it's the same as buildbuild pkg-config vs buildhost pkg-config.
