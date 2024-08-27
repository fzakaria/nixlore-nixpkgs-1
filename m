From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.45.24 -> 0.46.03
Date: Tue, 27 Aug 2024 04:19:47 +0000
Message-ID: <333222.c2311539562@nixpkgs.nixlore.dev>
In-Reply-To: <333222@nixpkgs.nixlore.dev>
References: <333222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333222#issuecomment-2311539562
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikaelFangel this works perfectly if you add `python3.pkgs.babel` to the `propogatedBuildInputs`.
