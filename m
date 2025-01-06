From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.30.5 -> 3.31.3
Date: Mon, 06 Jan 2025 07:49:06 +0000
Message-ID: <363395.c2572490974@nixpkgs.nixlore.dev>
In-Reply-To: <363395@nixpkgs.nixlore.dev>
References: <363395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363395#issuecomment-2572490974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches just appear to bump the deprecated  `cmake_minimum_required` < 3.10: https://github.com/editorconfig/editorconfig-core-test/pull/57 and https://github.com/editorconfig/editorconfig-core-test/pull/53

Sounds like the package is promoting deprecation warnings to errors or something. Bumping it sounds reasonable.
