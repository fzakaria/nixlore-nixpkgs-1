From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: 0.70.0 -> 1.1.0, matrix-authentication-service: 0.12.0 -> 0.13.0
Date: Wed, 05 Feb 2025 16:29:43 +0000
Message-ID: <374272.c2637425220@nixpkgs.nixlore.dev>
In-Reply-To: <374272@nixpkgs.nixlore.dev>
References: <374272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374272#issuecomment-2637425220
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for tackling the MaS update as well. I hope we don't need the Cargo.lock anymore. Please try using `cargoHash` and removing the `Cargo.lock` file.
