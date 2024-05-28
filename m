From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Tue, 28 May 2024 14:29:25 +0000
Message-ID: <310138.c2135366879@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#issuecomment-2135366879
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's up with Monado's DRIVER_ULV2? Does it just require an older version of the SDK?

Seems so

> `stdenvNoCC` can be used in place of `stdenv` for most of the ultraleap packages.

The ones that use `stdenv` also use `stdenv.cc.cc.lib`, so using stdenvNoCC doesn't have an advantage.
