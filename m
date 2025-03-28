From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix non-cross builds
Date: Fri, 28 Mar 2025 21:57:04 +0000
Message-ID: <394090.c2762660516@nixpkgs.nixlore.dev>
In-Reply-To: <394090@nixpkgs.nixlore.dev>
References: <394090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394090#issuecomment-2762660516
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New push fixes pkgsCross.aarch64-multiplatform.nss. idk why linux-linux builds really don't like the OS=linux parameter.
