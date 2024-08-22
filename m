From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Thu, 22 Aug 2024 11:42:54 +0000
Message-ID: <335660.c2304461705@nixpkgs.nixlore.dev>
In-Reply-To: <335660@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#issuecomment-2304461705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@ofborg build nixosTests.containers-hosts
@ofborg build nixosTests.containers-custom-pkgs
@ofborg build nixosTests.containers-imperative
