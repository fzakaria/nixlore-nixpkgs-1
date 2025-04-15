From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Tue, 15 Apr 2025 12:51:03 +0000
Message-ID: <398828.c2804949011@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2804949011
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: the wayland test passes, the x11 test seems to be problematic on master too when running on headless/wayland systems. I am not exactly sure why, the log suggests something about bad window IDs, but that is also somewhat out of scope to debug here. I am happy all dependents build and the wayland test works.

Update to the update: the x11 tests seem to succeed on master. I am confused.
