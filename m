From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_19: init at 2.19.1, nixVersions.unstable: 2.18 -> 2.19
Date: Mon, 27 Nov 2023 08:59:06 +0000
Message-ID: <269439.c1827399659@nixpkgs.nixlore.dev>
In-Reply-To: <269439@nixpkgs.nixlore.dev>
References: <269439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269439#issuecomment-1827399659
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the build failure is no `darwin`-specific and is a general incomplete dependency problem. Proposed an upstream fix as https://github.com/NixOS/nix/pull/9462
