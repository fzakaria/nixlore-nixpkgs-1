From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ffmpeg_5: drop
Date: Fri, 12 Jul 2024 18:30:33 +0000
Message-ID: <326618.c2226154417@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618#issuecomment-2226154417
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parsec should be fine with ffmpeg 4 until they decide to bump. During testing you probably caught the updated version (due to their autoupdater), however that differs from the version that is on nixpkgs currently
