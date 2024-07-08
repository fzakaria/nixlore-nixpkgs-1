From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.whenever: 0.5.2 -> 0.6.1
Date: Mon, 08 Jul 2024 01:08:10 +0000
Message-ID: <324631.c2212727133@nixpkgs.nixlore.dev>
In-Reply-To: <324631@nixpkgs.nixlore.dev>
References: <324631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324631#issuecomment-2212727133
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build log, it looks like `libiconv` is needed for buildInputs.
