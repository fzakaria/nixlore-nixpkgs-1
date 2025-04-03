From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove darwin.apple_sdk.frameworks (1)
Date: Thu, 03 Apr 2025 19:04:34 +0000
Message-ID: <394183.c2776684667@nixpkgs.nixlore.dev>
In-Reply-To: <394183@nixpkgs.nixlore.dev>
References: <394183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394183#issuecomment-2776684667
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once this is done, I would like to see `darwin.apple_sdk` (and `darwin.apple_sdk_11_0`) added to `darwin-aliases.nix`. It can be done separately, but that will allow a soft deprecation period for users of 25.05 before their removal in 25.11 (due to bumping the minimum version well past 11.3).
