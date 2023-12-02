From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql-auth: fix passwords in config files
Date: Sat, 02 Dec 2023 16:42:19 +0000
Message-ID: <271441.r1760922792@nixpkgs.nixlore.dev>
In-Reply-To: <271441@nixpkgs.nixlore.dev>
References: <271441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271441#pullrequestreview-1760922792
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes look good, would you mind updating the `nixosTests.auth-mysql`, which currently fails on master and in this pr?
