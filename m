From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: init at 0.4.5
Date: Tue, 18 Feb 2025 10:20:56 +0000
Message-ID: <368568.c2665196882@nixpkgs.nixlore.dev>
In-Reply-To: <368568@nixpkgs.nixlore.dev>
References: <368568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368568#issuecomment-2665196882
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>                     If you are using buildRustPackage, try setting useFetchCargoVendor = true and regenerating cargoHash.

This does not seem to work, but fetchCargoVendor does. nixpkgs-review is no longer complaining.

> When changing the hashing, please also bump to the latest version 0.4.7.

0.4.8 even.
