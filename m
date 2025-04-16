From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 07:21:57 +0000
Message-ID: <399086.c2808635438@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086#issuecomment-2808635438
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still depends on `libsoup_2_4` through `osm-gps-map` but that is orthogonal to this change. Do not see other obvious libsoup dependency in the expression.

good call -  looking at the build log, that should probably be dropped, it is not actually being recognized. I didn't see it was included in the closure!

(Not recognized either on master or on this version)
