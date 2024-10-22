From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use the same config file name for cargo-setup-hook and fetch-cargo-tarball
Date: Tue, 22 Oct 2024 14:39:28 +0000
Message-ID: <350446.c2429475516@nixpkgs.nixlore.dev>
In-Reply-To: <350446@nixpkgs.nixlore.dev>
References: <350446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350446#issuecomment-2429475516
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the most I could without breaking FOD which as I learned (again) leads to silent breakage. I believe any further changes would have to be with a different api so that users can opt-into it. I have not looked at https://github.com/NixOS/nixpkgs/pull/349360.
