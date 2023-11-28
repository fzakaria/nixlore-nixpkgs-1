From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_14.pkgs.timescaledb_toolkit
Date: Tue, 28 Nov 2023 15:40:32 +0000
Message-ID: <269710.c1830116367@nixpkgs.nixlore.dev>
In-Reply-To: <269710@nixpkgs.nixlore.dev>
References: <269710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269710#issuecomment-1830116367
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected this to 9ed7bfe46bf193e55a6fd8ae89dfe54b4dca2c18 (at least for Postgres 15)
