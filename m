From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Sat, 22 Jun 2024 09:39:17 +0000
Message-ID: <320999.c2183961376@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#issuecomment-2183961376
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build regressed on `clang` and `gcc-14`. Proposed downstream fix as https://github.com/NixOS/nixpkgs/pull/321723
