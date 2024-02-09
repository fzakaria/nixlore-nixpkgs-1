From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 09 Feb 2024 19:35:40 +0000
Message-ID: <271496.c1936494532@nixpkgs.nixlore.dev>
In-Reply-To: <271496@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#issuecomment-1936494532
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to find the exact cause. Using `llvmPackages_15` fixed the build on `aarch64-linux` however.
