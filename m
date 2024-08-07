From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 3.3.0 -> 4.0.0
Date: Wed, 07 Aug 2024 07:10:30 +0000
Message-ID: <332479.r2222860467@nixpkgs.nixlore.dev>
In-Reply-To: <332479@nixpkgs.nixlore.dev>
References: <332479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332479#pullrequestreview-2222860467
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The update works, however the generated code is not compatible with current stable version of Fast-DDS. It seems that (currently) unreleased version Fast-DDS 3 is needed.

Let's merge this in an attempt to prepare for Fast-DDS 3. If someone needs the older version, they can use fastddsgen from stable nixos-24.05.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
