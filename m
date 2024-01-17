From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtwebkit: fix build with GCC13 and libxml 2.12
Date: Wed, 17 Jan 2024 01:41:02 +0000
Message-ID: <281422.c1894796861@nixpkgs.nixlore.dev>
In-Reply-To: <281422@nixpkgs.nixlore.dev>
References: <281422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281422#issuecomment-1894796861
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding the patches. We should `fetchpatch` these since they're not really nixpkgs-specific and thus don't need to be copied into nixpkgs.
