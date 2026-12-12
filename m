From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nettle: point attr to nettle 4.x
Date: Sat, 12 Dec 2026 10:13:30 +0000
Message-ID: <598990.c7649749062@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990#issuecomment-7649749062
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also relevant maybe, i forgot to link this earlier: https://crates.io/crates/nettle-sys/3.0.0
So we might be able to bump nettle-sys users via cargo update in a bit once this propagates.
