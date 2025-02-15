From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Sat, 15 Feb 2025 11:00:14 +0000
Message-ID: <347965.c2660870709@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2660870709
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I changed the build-system of glibc to do what you suggested, looks reasonable.
Currently building cowsay with this patch to see how it behaves in practice.
