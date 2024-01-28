From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.{mapbox-gl-native,maplibre-gl-native}: fix build with gcc 13
Date: Sun, 28 Jan 2024 18:51:04 +0000
Message-ID: <284574.c1913688797@nixpkgs.nixlore.dev>
In-Reply-To: <284574@nixpkgs.nixlore.dev>
References: <284574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284574#issuecomment-1913688797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsForQt5.maplibre-gl-native` is also fixed by https://github.com/NixOS/nixpkgs/pull/283920 using a patch from Alpine.

I think `libsForQt5.mapbox-gl-native` can simply be removed from nixpkgs.
