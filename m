From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: fix determination for cross-compiled nixos system
Date: Fri, 01 Mar 2024 16:55:44 +0000
Message-ID: <292487.c1973540302@nixpkgs.nixlore.dev>
In-Reply-To: <292487@nixpkgs.nixlore.dev>
References: <292487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292487#issuecomment-1973540302
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth that makes sense, and is also more forgiving to potential usage of `==` for comparing these platforms, applied your recommendation
