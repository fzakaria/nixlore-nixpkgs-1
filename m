From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Sat, 28 Dec 2024 17:03:53 +0000
Message-ID: <368376.r2524766643@nixpkgs.nixlore.dev>
In-Reply-To: <368376@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#pullrequestreview-2524766643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the ltfat package was broken on all platforms only when you actually try to run a `octave.withPackages (ps: [ ps.ltfat ])`
