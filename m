From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Tue, 15 Apr 2025 16:41:35 +0000
Message-ID: <398828.c2806812007@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2806812007
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.mate{,-wayland}` cannot really test functionality of this package.

I [got a crash](https://github.com/mate-desktop/libmateweather/pull/133#discussion_r2045046451) when testing this :upside_down_face:
