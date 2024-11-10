From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: remove stdenv.cc.cc from runtimeDeps
Date: Sun, 10 Nov 2024 20:59:02 +0000
Message-ID: <354924.c2466915606@nixpkgs.nixlore.dev>
In-Reply-To: <354924@nixpkgs.nixlore.dev>
References: <354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354924#issuecomment-2466915606
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make sure that this change does not break screensharing or audio / video on wayland. I remember issues regarding those the last time this was touched.
