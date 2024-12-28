From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daemontools: fix build with gcc14
Date: Sat, 28 Dec 2024 22:44:49 +0000
Message-ID: <368939.c2564524146@nixpkgs.nixlore.dev>
In-Reply-To: <368939@nixpkgs.nixlore.dev>
References: <368939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368939#issuecomment-2564524146
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for review. `fetchDebianPatch` removed in favor of `fetchurl`.
