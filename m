From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Sat, 05 Oct 2024 11:18:01 +0000
Message-ID: <330316.c2395023354@nixpkgs.nixlore.dev>
In-Reply-To: <330316@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#issuecomment-2395023354
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get `ld: unknown option: --undefined-version` when I switched to `nixos-unstable` for macOS and using llvmPackages_17.
